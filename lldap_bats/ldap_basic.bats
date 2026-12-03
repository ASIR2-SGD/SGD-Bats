setup() {  
    load "${BATS_TEST_DIRNAME}/../common/common_setup"
    _common_setup  
}

#arithmetic format('%02d'%i)
@test "01. Check slapd.service is running" {        
    systemctl is-active --quiet lldap.service
}

@test "02. Check cn=admin,ou=people,dc=ies,dc=grao connection" {    
    ldapwhoami -H ldap://localhost:3890 -D cn=admin,ou=people,dc=ies,dc=grao -w password
}

@test "03. Check data tree read" {    
    ldapsearch -H ldap://localhost:3890 -D cn=admin,ou=people,dc=ies,dc=grao -w password -b dc=ies,dc=grao -LLL
}