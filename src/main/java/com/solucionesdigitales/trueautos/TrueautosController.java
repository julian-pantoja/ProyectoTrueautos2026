package com.solucionesdigitales.trueautos;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class TrueautosController {

    private final VehiculoRepository vehiculoRepository;
    private final OrdenServicioRepository ordenServicioRepository;

    public TrueautosController(VehiculoRepository vehiculoRepository, OrdenServicioRepository ordenServicioRepository) {
        this.vehiculoRepository = vehiculoRepository;
        this.ordenServicioRepository = ordenServicioRepository;
    }

    @GetMapping("/")
    public String inicio(Model model) {
        model.addAttribute("vehiculos", vehiculoRepository.findAll());
        model.addAttribute("ordenes", ordenServicioRepository.findAll());
        model.addAttribute("nuevoVehiculo", new Vehiculo());
        model.addAttribute("nuevaOrden", new OrdenServicio());
        return "index";
    }

    @PostMapping("/vehiculos/guardar")
    public String guardarVehiculo(@ModelAttribute Vehiculo vehiculo) {
        vehiculoRepository.save(vehiculo);
        return "redirect:/";
    }

    @PostMapping("/ordenes/guardar")
    public String guardarOrden(@ModelAttribute OrdenServicio orden) {
        ordenServicioRepository.save(orden);
        return "redirect:/";
    }
}

