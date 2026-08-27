package com.kiranacademy.onlineexam3;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface UsersRepository extends JpaRepository<Users, String> {

    Users findByUsernameAndEmailidAndDateofbirth(
            String username,
            String emailid,
            String dateofbirth
    );
}