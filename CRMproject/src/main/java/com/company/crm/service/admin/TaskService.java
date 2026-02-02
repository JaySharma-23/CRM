
package com.company.crm.service.admin;

import java.util.List;

import com.company.crm.dao.admin.TaskDAO;
import com.company.crm.entity.Task;

public class TaskService {

    private TaskDAO dao = new TaskDAO();

    public void addTask(String title, String description, String counsellor) {
        Task task = new Task();
        task.setTitle(title);
        task.setDescription(description);
        task.setCounsellor(counsellor);
        task.setStatus("Pending");

        dao.save(task);
    }

    public List<Task> getAllTasks() {
        return dao.getAllTasks();
    }
}
//
//package com.company.crm.service.admin;
//
//import com.company.crm.dao.admin.TaskDAO;
//import com.company.crm.dao.counsellor.CounsellorDAO;
//import com.company.crm.entity.Counsellor;
//import com.company.crm.entity.Task;
//
//public class TaskService {
//
//    private TaskDAO taskDAO = new TaskDAO();
//    private CounsellorDAO counsellorDAO = new CounsellorDAO();
//
//    public void createTask(String title, String description, String counsellorUsername) {
//
//        Counsellor counsellor = counsellorDAO.findByUsername(counsellorUsername);
//
//        Task task = new Task();
//        task.setTitle(title);
//        task.setDescription(description);
//        task.setStatus("Pending");
//        task.setCounsellor(counsellor); // ⭐ IMPORTANT
//
//        taskDAO.save(task);
//    }
//}
