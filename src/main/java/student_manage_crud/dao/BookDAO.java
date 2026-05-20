package student_manage_crud.dao;

import java.util.List;

import javax.persistence.*;

import org.springframework.stereotype.Repository;

import student_manage_crud.dto.Book;

@Repository
public class BookDAO {

    EntityManagerFactory emf = Persistence.createEntityManagerFactory("dev");
    EntityManager em = emf.createEntityManager();
    EntityTransaction et = em.getTransaction();

    // 🔹 INSERT
    public void insert(Book book) {
        et.begin();
        em.persist(book);
        et.commit();
    }

    // 🔹 VIEW ALL
    public List<Book> viewAll() {
        Query q = em.createQuery("SELECT b FROM Book b");
        return q.getResultList();
    }

    // 🔹 UPDATE
    public void edit(Book book) {
        et.begin();
        em.merge(book);
        et.commit();
    }

    // 🔹 DELETE
    public void delete(int id) {
        Book b = em.find(Book.class, id);
        if (b != null) {
            et.begin();
            em.remove(b);
            et.commit();
        }
    }

    // 🔹 DELETE ALL
    public String deleteAll() {
        et.begin();
        Query q = em.createQuery("DELETE FROM Book");
        int count = q.executeUpdate();
        et.commit();
        return count + " records deleted";
    }

    // 🔹 FETCH BY ID
    public Book fetchbyid(int id) {
        return em.find(Book.class, id);
    }
}