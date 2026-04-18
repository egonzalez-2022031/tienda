package com.eddergonzalez.tienda.service;

import com.eddergonzalez.tienda.entity.Categoria;

import java.util.List;

public interface CategoriaService {

    List<Categoria> listar();
    Categoria crear(Categoria categoria);
    Categoria actualizar(Integer id, Categoria categoria);
    Categoria buscarPorId(Integer id);
    void eliminar(Integer id);
}
