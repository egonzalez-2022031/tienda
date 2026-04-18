package com.eddergonzalez.tienda.controller;

import com.eddergonzalez.tienda.entity.DetallePedido;
import com.eddergonzalez.tienda.entity.Pedido;
import com.eddergonzalez.tienda.service.DetallePedidoService;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;


import java.util.List;

@Validated
@Controller
@RequestMapping("/api/detallePedido")
public class DetallePedidoController {

    private final DetallePedidoService detallePedidoService;

    public DetallePedidoController(DetallePedidoService detallePedidoService) {
        this.detallePedidoService = detallePedidoService;
    }

    @GetMapping
    public String listar(Model model) {
        model.addAttribute("detallePedidos", detallePedidoService.listar());
        return "detallePedido";
    }

    @GetMapping("/nuevo")
    public String nuevo(Model model) {
        model.addAttribute("detallePedido", new DetallePedido());
        model.addAttribute("modoEdicion", false);
        return "detallePedido-form";
    }

    @PostMapping("/guardar")
    public String crear(@Valid @ModelAttribute("detallePedido") DetallePedido detallePedido,
                        BindingResult result,
                        Model model) {

        if (result.hasErrors()){
            model.addAttribute("modoEdicion", false);
            return "detallePedido-form";
        }

        detallePedidoService.crear(detallePedido);
        return "redirect:/api/detallePedido";
    }

    @GetMapping("/editar/{id}")
    public String editar(@PathVariable Integer id, Model model) {
        model.addAttribute("detallePedido", detallePedidoService.buscarPorId(id));
        model.addAttribute("modoEdicion", true);
        return "detallePedido-form";
    }

    @PostMapping("/actualizar/{id}")
    public String actualizar(@PathVariable Integer id,
                             @Valid @ModelAttribute("detallePedido") DetallePedido detallePedido,
                             BindingResult result,
                             Model model) {

        if (result.hasErrors()) {
            model.addAttribute("modoEdicion", true);
            return "detallePedido-form";
        }

        detallePedidoService.actualizar(id, detallePedido);
        return "redirect:/api/detallePedido";
    }

    @GetMapping("/eliminar/{id}")
    public String eliminar(@PathVariable Integer id) {
        detallePedidoService.eliminar(id);
        return "redirect:/api/detallePedido";
    }
}
