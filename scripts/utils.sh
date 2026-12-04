#utils.sh

#utilities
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
