#!/bin/sh
#this project manager is only for me, who frequently writes in C.
#first ting: implement basic commands, new, delete, list, and config
#niceties to add: goto, help

projmanDir="${HOME}/.projman"
configFile="${projmanDir}/projman.conf"
helpFile="${projmanDir}/help.txt"
indexDir="${projmanDir}/indices"

#basic projman checks before starting
projmanHasDir() {
	if ! [ -d "${projmanDir}" ]; then
		echo "projman is not initialized. consider setting it up."
		echo "see \"projman help\" for more details on usage."
		return 1
	fi
	return 0
}

projmanHasConfigFile() {
	if ! projmanHasDir; then return 1; fi
	if ! [ -f "${configFile}" ]; then
		echo "projman does not have a proper config file."
		echo "consider fixing by generating a new one."
		echo "see \"projman help\" for more details on usage."
		return 1
	fi
	return 0
}

projmanHasIndexDir() {
	if ! projmanHasDir; then return 1; fi
	if ! [ -d "${indexDir}" ]; then
		echo "projman does not have an index directory"
		echo "consider fixing by generating a new one."
		echo "see \"projman help\" for more details on usage."
		return 1
	fi
	return 0
}

projmanIsConfigured() {
	if ! projmanHasConfigFile; then return 1; fi
	if ! projmanHasIndexDir; then return 1; fi
	return 0
}

#utilities
argNotZero() {
	if [ -z "${1}" ]; then return 1; fi
	return 0
}

#let's implement "projman new myProject"
#projmanNew assumes that projman is configured, and is fed with all args
#expects to be executed where the project directory will reside.

#start projman new
#arg 1: index name
projmanHasIndex() {
	if ! [ -f "${indexDir}/${1}" ]; then
		return 1
	fi
	return 0
}

#arg 1: index name
#arg 2: directory path inside index
projmanCreateIndex() {
	touch "${indexDir}/${1}"
	echo "${2}" > "${indexDir}/${1}"
	return 0;
}

#i dont care, this is just for C projects.
#arg 1: dir name
projmanCreateDirTree() {
	mkdir "${1}"
	mkdir "${1}/bin" "${1}/obj" "${1}/lib" "${1}/src"
	touch "${1}/Makefile"
	return 0
}

# for this is passed with ${@},
# arg 1: "new"
# arg 2: project name
projmanNew() {
	if ! projmanIsConfigured; then return 1; fi
	if ! argNotZero "${2}"; then 
		echo "specify the new project's name."
		return 1 
	fi

	if projmanHasIndex "${2}"; then
		echo "index already exists, aborting."
		return 1
	fi

	if projmanHasDir "${2}"; then
		echo "directory named \"${2}\" exists here, aborting."
		return 1
	fi

	if ! projmanCreateIndex "${2}" "$(pwd)/${2}"; then return 1; fi
	if ! projmanCreateDirTree "${2}"; then return 1; fi
	return 0
}
#end projman new

case "${1}" in
	"new")    projmanNew "${@}";;
	"delete") projmanDelete "${@}";;
	"list")   projmanList "${@}";;
	"config") projmanConfig "${@}";;
esac
