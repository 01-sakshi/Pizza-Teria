package com.backend.dao;

import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertSame;
import static org.mockito.Mockito.when;

import java.util.Optional;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import com.backend.model.Login;
import com.backend.model.User;

@ExtendWith(MockitoExtension.class)
class UserDataServiceTest {

	@Mock
	private UserDao userDao;

	@InjectMocks
	private UserDataService userDataService;

	@Test
	void validateUserReturnsUserWhenPasswordMatches() {
		User user = new User();
		user.setUsername("stage7-user");
		user.setPassword("test-password");
		when(userDao.findById("stage7-user")).thenReturn(Optional.of(user));

		User validatedUser = userDataService.validateUser(new Login("stage7-user", "test-password"));

		assertSame(user, validatedUser);
	}

	@Test
	void validateUserReturnsNullWhenPasswordDoesNotMatch() {
		User user = new User();
		user.setUsername("stage7-user");
		user.setPassword("test-password");
		when(userDao.findById("stage7-user")).thenReturn(Optional.of(user));

		User validatedUser = userDataService.validateUser(new Login("stage7-user", "incorrect-password"));

		assertNull(validatedUser);
	}
}
