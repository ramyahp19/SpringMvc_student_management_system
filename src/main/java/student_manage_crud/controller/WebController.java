package student_manage_crud.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import org.springframework.web.servlet.ModelAndView;

import student_manage_crud.dao.BookDAO;
import student_manage_crud.dto.Book;

@Controller
public class WebController {

    // ✅ Use Dependency Injection (BEST PRACTICE)
    @Autowired
    private BookDAO bookDao;

    // 🔹 INSERT
    @RequestMapping("/saveBook")
    @ResponseBody
    public String insert(@ModelAttribute Book book) {
        bookDao.insert(book);
        return "Data Inserted Successfully";
    }

    // 🔹 VIEW ALL
    @RequestMapping("/viewBooks")
    public ModelAndView viewAll() {
        List<Book> list = bookDao.viewAll();

        ModelAndView mv = new ModelAndView("viewAll.jsp");
        mv.addObject("data", list);
        return mv;
    }

    // 🔹 UPDATE
    @RequestMapping("/update")
    public ModelAndView update(@ModelAttribute Book book) {

        bookDao.edit(book);

        List<Book> list = bookDao.viewAll();

        ModelAndView mv = new ModelAndView("viewAll.jsp");
        mv.addObject("data", list);
        return mv;
    }

    // 🔹 DELETE
    @RequestMapping("/delete")
    public ModelAndView delete(@RequestParam("id") int id) {

        bookDao.delete(id);

        List<Book> list = bookDao.viewAll();

        ModelAndView mv = new ModelAndView("viewAll.jsp");
        mv.addObject("data", list);
        return mv;
    }

    // 🔹 DELETE ALL
    @RequestMapping("/deleteAll")
    @ResponseBody
    public String deleteAll() {
        return bookDao.deleteAll();
    }

    // 🔹 FETCH BY ID
    @RequestMapping("/fetchById")
    public ModelAndView fetchById(@RequestParam("id") int id) {

        Book book = bookDao.fetchbyid(id);

        ModelAndView mv = new ModelAndView("fid.jsp");
        mv.addObject("book", book);
        return mv;
    }
}