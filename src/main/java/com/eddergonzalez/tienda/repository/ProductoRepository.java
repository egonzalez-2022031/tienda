package com.eddergonzalez.tienda.repository;

import com.eddergonzalez.tienda.entity.Producto;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ProductoRepository extends JpaRepository<Producto, Integer> {
}
