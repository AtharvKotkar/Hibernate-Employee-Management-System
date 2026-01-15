package com.ems.util;

import org.hibernate.Session;

public class HibernateTest {

    public static void main(String[] args) {

        Session session = HibernateUtil
                .getSessionFactory()
                .openSession();

        if (session != null) {
            System.out.println("Oracle DB Connected via Hibernate");
        }

        session.close();
    }
}
