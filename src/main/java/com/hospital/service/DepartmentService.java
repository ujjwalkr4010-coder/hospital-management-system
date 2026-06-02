package com.hospital.service;

import com.hospital.dao.DepartmentDAO;
import com.hospital.entity.Department;

import java.util.List;

/**
 * DepartmentService - Business logic for Department operations
 *
 * @author BCA Group Project Team
 */
public class DepartmentService {

    private final DepartmentDAO departmentDAO = new DepartmentDAO();

    public boolean addDepartment(String deptName, String description) {
        Department dept = new Department(deptName, description);
        return departmentDAO.save(dept);
    }

    public boolean updateDepartment(int deptId, String deptName, String description) {
        Department dept = departmentDAO.findById(deptId);
        if (dept == null) return false;
        dept.setDeptName(deptName);
        dept.setDescription(description);
        return departmentDAO.update(dept);
    }

    public boolean deleteDepartment(int deptId) {
        return departmentDAO.delete(deptId);
    }

    public Department getDepartmentById(int deptId) {
        return departmentDAO.findById(deptId);
    }

    public List<Department> getAllDepartments() {
        return departmentDAO.findAll();
    }
}
