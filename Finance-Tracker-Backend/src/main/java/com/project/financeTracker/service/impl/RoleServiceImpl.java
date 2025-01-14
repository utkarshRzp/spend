package com.project.financeTracker.service.impl;

import com.project.financeTracker.exception.ResourceNotFoundException;
import com.project.financeTracker.model.Role;
import com.project.financeTracker.payload.RoleDto;
import com.project.financeTracker.repository.RoleRepository;
import com.project.financeTracker.service.RoleService;
import org.modelmapper.ModelMapper;
import org.springframework.stereotype.Service;

@Service
public class RoleServiceImpl implements RoleService {
    private final RoleRepository roleRepository;
    private final ModelMapper modelMapper;

    public RoleServiceImpl(RoleRepository roleRepository, ModelMapper modelMapper) {
        this.roleRepository = roleRepository;
        this.modelMapper = modelMapper;
    }
    @Override
    public RoleDto createRole(RoleDto roleDTO) {
        Role role = mapToRole(roleDTO);
        roleRepository.save(role);
        return mapToRoleDto(role);
    }

    @Override
    public RoleDto getRoleById(long id) {
        Role role = roleRepository.findById(id).orElseThrow(() -> new ResourceNotFoundException("Role", "Id", id));
        return mapToRoleDto(role);
    }

    @Override
    public RoleDto updateRole(RoleDto roleDTO, long id) {
        Role role = roleRepository.findById(id).orElseThrow(() -> new ResourceNotFoundException("Role", "Id", id));
        role.setName(roleDTO.getName());
        Role savedRole = roleRepository.save(role);
        return mapToRoleDto(savedRole);
    }

    @Override
    public void deleteRole(long id) {
        Role role = roleRepository.findById(id).orElseThrow(() -> new ResourceNotFoundException("Role", "Id", id));
        roleRepository.delete(role);
    }

    private RoleDto mapToRoleDto(Role role) {
        return modelMapper.map(role, RoleDto.class);
    }

    private Role mapToRole(RoleDto roleDto) {
        return modelMapper.map(roleDto, Role.class);
    }
}
