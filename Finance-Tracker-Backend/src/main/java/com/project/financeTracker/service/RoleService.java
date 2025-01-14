package com.project.financeTracker.service;

import com.project.financeTracker.payload.RoleDto;

public interface RoleService {
    RoleDto createRole(RoleDto roleDTO);

    RoleDto getRoleById(long id);

    RoleDto updateRole(RoleDto roleDTO, long id);

    void deleteRole(long id);

}
