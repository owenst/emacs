#!/usr/bin/env bash

# debug - run and print commands
# set -x

# run from the directory this script lives in so relative paths work
cd "$(dirname "$0")"

# ADD ALIASES, FIND BASHRC and ONLY ONCE are inclusion guards
echo "Creating alias file link"
./link-file.sh .aliases

echo "Creating jed and nano config links"
./link-file.sh .jedrc
./link-file.sh .nanorc

echo

if [ $SHELL = "/bin/zsh" ]
then
    echo "Running zsh config!"
    zsh zsh_config.sh
elif [ $SHELL = "/bin/bash" ]
then
    echo "Running bash config!"
    ./bash_config.sh
fi

echo
echo
echo



#configure git

echo "Configuring git for work and locally for emacs repo"

# git config --global user.name "Trevor"
# git config --global user.email "trevor.owens@gmail.com"
# git config --global credential.helper 'cache --timeout 300000'
git config --global alias.hist "log --pretty=format:'%h %ad | [%an] %s%d' --graph --date=short"
git config user.name "owenst"
git config user.email "164865+owenst@users.noreply.github.com"


echo
echo "Printing git config"
echo ">> git config -l"
echo
git config -l
echo

