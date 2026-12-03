#!/bin/sh
#this project manager is only for me, who frequently writes in C.
#first ting: implement basic commands, new, delete, list, and config
#niceties to add: goto, help

projmanDir="${HOME}/.projman"
configFile="${projmanDir}/projman.conf"
helpFile="${projmanDir}/help.txt"
indexDir="${projmanDir}/index"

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

#new
projmanHasIndex() {
	if ! [ -f "${indexDir}/${1}" ]; then
		return 1
	fi
	return 0
}

projmanHasDirTree() {
	if [ -d "${1}" ]; then return 0; fi
	return 1
}

projmanCreateIndex() {
	touch "${indexDir}/${1}"
	echo "${2}" > "${indexDir}/${1}"
	return 0;
}

projmanCreateDirTree() {
	mkdir "${1}"
	mkdir "${1}/bin" "${1}/obj" "${1}/lib" "${1}/src"
	touch "${1}/Makefile"
	return 0
}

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

	if projmanHasDirTree "${2}"; then
		echo "directory named \"${2}\" exists here, aborting."
		return 1
	fi

	if ! projmanCreateIndex "${2}" "$(pwd)/${2}"; then return 1; fi
	if ! projmanCreateDirTree "${2}"; then return 1; fi
	return 0
}

#config
projmanConfigInit() {
	if projmanIsConfigured; then
		echo "cannot initialize projman: already configured."
		return 1
	fi

	mkdir "${projmanDir}"
	mkdir "${indexDir}"
	touch "${configFile}"
	touch "${helpFile}"

	return 0
}

#do not do the config yet.
projmanConfig() {
	case "${2}" in 
		"init") projmanConfigInit "${@}";;
	esac
	return 0
}

#help
projmanHelp() {
	if [ -f "${helpFile}" ]; then
		cat "${helpFile}"
		return 0
	fi
	return 1
}

case "${1}" in
	"new")    projmanNew "${@}";;
	"delete") projmanDelete "${@}";;
	"list")   projmanList "${@}";;
	"help")   projmanHelp "${@}";;
	"config") projmanConfig "${@}";;
esac
