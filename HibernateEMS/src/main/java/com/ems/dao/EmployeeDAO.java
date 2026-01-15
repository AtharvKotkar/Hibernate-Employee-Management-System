package com.ems.dao;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import com.ems.entity.Employee;
import com.ems.util.HibernateUtil;

public class EmployeeDAO {

    public List<Employee> getAllEmployees() {

        Session session = HibernateUtil
                .getSessionFactory()
                .openSession();

        Query<Employee> query =
                session.createQuery("from Employee", Employee.class);

        List<Employee> list = query.list();

        session.close();

        return list;
    }
    
    public Employee getEmployeeById(int id) {

        Session session = HibernateUtil
                .getSessionFactory()
                .openSession();

        Employee emp = session.get(Employee.class, id);

        session.close();

        return emp;
    }
    
    public void addEmployee(Employee e) {

        Session session = HibernateUtil
                .getSessionFactory()
                .openSession();

        Transaction tx = session.beginTransaction();

        session.save(e);

        tx.commit();
        session.close();
    }
    
    public void updateEmployee(Employee e) {

        Session session = HibernateUtil
                .getSessionFactory()
                .openSession();

        Transaction tx = session.beginTransaction();

        session.update(e);   

        tx.commit();
        session.close();
    }
    
    public void deleteEmployee(int id) {

        Session session = HibernateUtil
                .getSessionFactory()
                .openSession();

        Transaction tx = session.beginTransaction();

        // delete child records first
        session.createNativeQuery(
            "DELETE FROM JOB_HISTORY WHERE EMPLOYEE_ID = :id")
            .setParameter("id", id)
            .executeUpdate();

        // delete parent record
        session.createNativeQuery(
            "DELETE FROM EMPLOYEES WHERE EMPLOYEE_ID = :id")
            .setParameter("id", id)
            .executeUpdate();

        tx.commit();
        session.close();
    }


}
