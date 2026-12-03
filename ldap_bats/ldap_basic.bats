setup() {  
    load "${BATS_TEST_DIRNAME}/../common/common_setup"
    _common_setup  
}

#arithmetic format('%02d'%i)
@test "01. Check slapd.service is running" {        
    systemctl is-active --quiet slapd.service
}

@test "02. Check anonymous connection" {    
    ldapwhoami -x -H ldap://localhost
}

@test "03. Check data tree read" {    
    ldapsearch -x -H ldap://localhost -b dc=ies,dc=grao -s base 
}

@test "04. Check config tree with local user" {    
    ldapsearch -Y EXTERNAL -H ldapi:/// -b cn=config -s base -LLL
}

@test "05. Check config tree with user cn=admin,cn=config (1234)" {    
    ldapsearch -H ldap://localhost -D cn=admin,cn=config -w 1234 -b cn=config -s base
}

@test "06. Check TLS" {    
    ldapsearch -x -ZZ -H ldap://localhost -b dc=ies,dc=grao -s base 
}

@test "07. Check LDAPS" {    
        ldapsearch -x -H ldaps://localhost -b dc=ies,dc=grao -s base 

}



