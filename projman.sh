#!/bin/sh
#this project manager is only for me, who frequently writes in C.
#first ting: implement basic commands, new, delete, list, and config
#niceties to add: goto, help

#done impl: "create", "delete"

projmanDir="${HOME}/.projman"
configFile="${projmanDir}/projman.conf"
helpFile="${projmanDir}/help.txt"
indexDir="${projmanDir}/index"

#
#
# utilities
#
#
argIsZero() {
	if [ -z "${1}" ]; then return 0; fi
	return 1
}

#file ops
testForFile() {
	if [ -f "${1}" ]; then return 0; fi
	return 1;
}

testForDir() {
	if [ -d "${1}" ]; then return 0; fi
	return 1
}

readFile() {
	if cat "${1}"; then return 0; fi
	return 1
}

writeFile() {
	if echo "${2}" > "${1}"; then return 0; fi
	return 1
}

deleteFile() {
	if rm -f "${1}"; then return 0; fi
	return 1
}

deleteDir() {
	if rm -rf "${1}"; then return 0; fi
	return 1
}

#
#
# projman utilities
#
#
projmanTestForIndex() {
	if testForFile "${projmanDir}/${1}"; then return 0; fi
	return 1
}

projmanReadIndex() {
	if cat "${indexDir}/${1}"; then return 0; fi
	return 1;
}

#projman checkers
projmanHasDir() {
	if testForDir "${projmanDir}"; then return 0; fi
	
	echo "projman is not initialized. consider setting it up."
	echo "see \"projman help\" for more details on usage."
	return 1
}

projmanHasConfigFile() {
	if testForFile "${configFile}"; then return 0; fi

	echo "projman does not have a proper config file."
	echo "consider fixing by generating a new one."
	echo "see \"projman help\" for more details on usage."
	return 1
}

projmanHasIndexDir() {
	if testForDir "${indexDir}"; then return 0; fi

	echo "projman does not have an index directory"
	echo "consider fixing by generating a new one."
	echo "see \"projman help\" for more details on usage."
	return 1
}

projmanIsConfigured() {
	echo "check if configured..."
	if ! projmanHasConfigFile; then return 1; fi
	if ! projmanHasIndexDir; then return 1; fi
	return 0
}


#
#
# help
#
#
projmanHelp() {
	if [ -f "${helpFile}" ]; then
		cat "${helpFile}"
		return 0
	fi
	return 1
}

#
#
# create
#
#
projmanCreateIndex() {
	echo "creating index..."
	indexFilePath="${indexDir}/${1}"
	indexFileContent="${2}"
	if projmanTestForIndex "${1}"; then
		echo "index \"${1}\" already exists. abort."
		return 1
	fi
	writeFile "${indexFilePath}" "${indexFileContent}"
	return 0;
}

projmanCreateDirTree() {
	echo "creating dir tree..."
	if testForDir "$(pwd)/${1}"; then 
		echo "there is a directory named \"${1}\" here. abort."
		return 1
	fi

	mkdir "${1}"
	mkdir "${1}/bin" "${1}/obj" "${1}/lib" "${1}/src"
	touch "${1}/Makefile"
	return 0
}

projmanCreate() {
	echo "creating \"${2}\"..."
	if argIsZero "${2}"; then 
		echo "specify the new project's name."
		return 1 
	fi
	if ! projmanIsConfigured; then return 1; fi

	if ! projmanCreateDirTree "${2}"; then return 1; fi
	if ! projmanCreateIndex "${2}" "$(pwd)/${2}"; then return 1; fi
	echo "done."
	return 0
}

#
#
# delete
#
#
projmanDeleteIndex() {
	echo "deleting index"
	if deleteFile "${indexDir}/${1}"; then return 0; fi
	return 1
}

projmanDeleteDirTree() {
	echo "deleting dir tree"
	directory="$(projmanReadIndex "${1}")" 
	if ! testForDir "${directory}"; then return 1; fi
	if ! deleteDir "${directory}"; then return 1; fi
	return 0
}

projmanDelete() {
	if ! projmanIsConfigured; then return 1; fi
	if argIsZero "${2}"; then
		echo "specify the projects name for deletion."
		return 1
	fi

	if ! projmanDeleteDirTree "${2}"; then return 1; fi
	if ! projmanDeleteIndex "${2}"; then return 1; fi
	return 0
}

#
#
# list
#
#
projmanList() {
	if ! projmanIsConfigured; then return 1; fi
	for file in "${indexDir}"/*; do
		echo "${file##*/} > $(readFile "${file}")"
	done
	return 0
}

#
#
# entry point
#
#
case "${1}" in
	"create") projmanCreate "${@}";;
	"delete") projmanDelete "${@}";;
	"list")   projmanList "${@}";;
	"help")   projmanHelp "${@}";;
	"config") projmanConfig "${@}";;
esac
