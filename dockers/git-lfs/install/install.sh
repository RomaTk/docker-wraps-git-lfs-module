#!/bin/bash

cd ./saved-versions
[ $? -ne 0 ] && exit 1

dest_folder="./downloaded"

if [ ! -d "$dest_folder" ]; then
    mkdir -p "$dest_folder"
    [ $? -ne 0 ] && exit 1
fi

tar -xzf "downloaded.tar.gz" -C "$dest_folder" --strip-components=1
[ $? -ne 0 ] && exit 1

cd "$dest_folder"
[ $? -ne 0 ] && exit 1

./install.sh
[ $? -ne 0 ] && exit 1

git lfs install
[ $? -ne 0 ] && exit 1

apt autoremove -y
[ $? -ne 0 ] && exit 1

exit 0