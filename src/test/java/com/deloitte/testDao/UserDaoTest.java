
package com.deloitte.testDao;

import static org.junit.jupiter.api.Assertions.*;

import java.util.UUID;

import org.junit.jupiter.api.AfterAll;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.Test;
import org.springframework.context.annotation.AnnotationConfigApplicationContext;

import com.deloitte.config.TestConfig;   // <-- use your TestConfig
import com.deloitte.dao.UserDao;
import com.deloitte.model.User;

class UserDaoTest {

  static AnnotationConfigApplicationContext context;
  static UserDao userDao;

  @BeforeAll
  static void setup() {
    context = new AnnotationConfigApplicationContext(TestConfig.class);
    userDao = context.getBean(UserDao.class);
  }

  @AfterAll
  static void tearDown() {
    context.close();
  }

  @Test
  void insert_and_findByEmail() {
    String email = "john+" + UUID.randomUUID() + "@email.com";

    User u = new User();
    u.setEmail(email);
    u.setPassword("john123");
    // set other required fields here if your table needs them (e.g., u.setName("John"))

    assertEquals(1, userDao.insert(u));

    User found = userDao.findByEmail(email);
    assertNotNull(found);
    assertEquals(email, found.getEmail());
  }

  @Test
  void findByEmailAndPassword_returns_user_when_correct() {
    String email = "login+" + UUID.randomUUID() + "@email.com";

    User u = new User();
    u.setEmail(email);
    u.setPassword("secret");
    // set other required fields here if needed

    assertEquals(1, userDao.insert(u));

    assertNotNull(userDao.findByEmailAndPassword(email, "secret"));
    assertNull(userDao.findByEmailAndPassword(email, "wrong"));
  }

  @Test
  void emailExists_true_after_insert() {
    String email = "exists+" + UUID.randomUUID() + "@email.com";

    assertFalse(userDao.emailExists(email));

    User u = new User();
    u.setEmail(email);
    u.setPassword("p");
    // set other required fields here if needed

    assertEquals(1, userDao.insert(u));

    assertTrue(userDao.emailExists(email));
  }
}
