setup() {  
    load "${BATS_TEST_DIRNAME}/../common/common_setup"
    _common_setup  
}

@test "01.Check CA_Root certificatee " {    
    run openssl x509 -in /etc/ssl/certs/root_ca.pem -noout -issuer
    assert_output "issuer=O=profesor-ca, CN=profesor-ca Root CA"    
}

@test "02. Check sssd.service is active" {                
    systemctl is-active sssd.service    
}


@test "03. Check ldap users " {                
    getent passwd alumno
    getent passwd alumno_asir2
    getent passwd profesor
}