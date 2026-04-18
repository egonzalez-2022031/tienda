package com.eddergonzalez.tienda.repository;

import com.eddergonzalez.tienda.entity.Pedido;
import org.springframework.data.jpa.repository.JpaRepository;

public interface PedidoRepository extends JpaRepository<Pedido, Integer> {

}
