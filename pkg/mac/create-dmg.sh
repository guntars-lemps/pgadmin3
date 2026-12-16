#!/bin/sh
DMG_SOURCES="./pgAdmin3.app"
DMG_LICENCE=./pkg/mac/licence.r
DMG_ICON=./pkg/mac/pgAdmin3.icns
DMG_IMAGE=./pgAdmin3.dmg
DMG_NAME=pgAdmin3
HDIUTIL=/usr/bin/hdiutil
REZ="/usr/bin/Rez /System/Library/Frameworks/Carbon.framework/Versions/A/Headers/*.r"

DMG_DIR=$DMG_IMAGE.src

if test -e "$DMG_DIR"; then
	echo "Directory $DMG_DIR already exists. Please delete it manually." >&2
	exit 1
fi

echo "Cleaning up"
rm -f "$DMG_IMAGE" || exit 1
mkdir "$DMG_DIR" || exit 1

echo "Copying data into temporary directory"
for src in $DMG_SOURCES; do
	cp -R "$src" "$DMG_DIR" || exit 1
done

echo "Creating image"
$HDIUTIL create -quiet -srcfolder "$DMG_DIR" -format UDZO -volname "$DMG_NAME" -ov "$DMG_IMAGE" || exit 1
rm -rf "$DMG_DIR" || exit 1

# The Carbon resource headers needed for the licence are gone from current macOS
if test -d /System/Library/Frameworks/Carbon.framework/Versions/A/Headers; then
	echo "Attaching License to image"
	$HDIUTIL unflatten -quiet "$DMG_IMAGE" || exit 1
	$REZ "$DMG_LICENCE" -a -o "$DMG_IMAGE" || exit 1
	$HDIUTIL flatten -quiet "$DMG_IMAGE" || exit 1
fi

# Give the image file itself the pgAdmin icon (stored in its resource fork)
if test -x /usr/bin/sips && test -x /usr/bin/DeRez && test -x /usr/bin/Rez && test -x /usr/bin/SetFile; then
	echo "Setting image icon"
	cp "$DMG_ICON" "$DMG_IMAGE.icns" || exit 1
	/usr/bin/sips -i "$DMG_IMAGE.icns" > /dev/null || exit 1
	/usr/bin/DeRez -only icns "$DMG_IMAGE.icns" > "$DMG_IMAGE.rsrc" || exit 1
	/usr/bin/Rez -append "$DMG_IMAGE.rsrc" -o "$DMG_IMAGE" || exit 1
	/usr/bin/SetFile -a C "$DMG_IMAGE" || exit 1
	rm -f "$DMG_IMAGE.icns" "$DMG_IMAGE.rsrc"
fi
