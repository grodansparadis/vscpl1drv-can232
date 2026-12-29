# CPack per-generator options (CPACK_PROJECT_CONFIG_FILE).
#
# On Linux the driver is installed to the absolute path
# /var/lib/vscp/drivers/level1. DEB and RPM handle that; an archive
# leaves absolute paths out, so the TGZ is made with DESTDIR and holds
# the same tree as the packages (usr/... and var/...), for tar -C /.
if(CPACK_GENERATOR STREQUAL "TGZ" AND CPACK_SYSTEM_NAME STREQUAL "Linux")
  set(CPACK_SET_DESTDIR ON)
  set(CPACK_INSTALL_PREFIX "/usr")
endif()
