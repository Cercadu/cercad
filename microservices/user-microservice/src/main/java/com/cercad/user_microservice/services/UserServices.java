package com.cercad.user_microservice.services;

import com.cercad.user_microservice.models.UserModel;
import com.cercad.user_microservice.repositories.UserRepository;
import jakarta.transaction.Transactional;
import org.springframework.stereotype.Service;

@Service
public class UserServices {

    final UserRepository userRepository;

    public  UserServices(UserRepository userRepository){
        this.userRepository = userRepository;
    }

    @Transactional
    public UserModel save(UserModel userModel){
        return userRepository.save(userModel);
    }

}
