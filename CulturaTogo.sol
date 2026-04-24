// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title CulturaTogo
 * @dev Registro de elasticidad de masas fermentadas y quimica de salsas claras.
 * Serie: Sabores de Africa (54/55)
 */
contract CulturaTogo {

    struct Plato {
        string nombre;
        string ingredientes;
        string preparacion;
        uint256 elasticidadMasa;      // Capacidad de estiramiento del Akoume (1-100)
        uint256 nivelAcidez;          // Nivel de fermentacion lactica (1-10)
        bool usaAceiteDePalma;        // Base lipidica tradicional
        uint256 likes;
        uint256 dislikes;
    }

    mapping(uint256 => Plato) public registroCulinario;
    uint256 public totalRegistros;
    address public owner;

    constructor() {
        owner = msg.sender;
        // Inauguramos con el Akoumé (Ingenieria del Maiz Fermentado)
        registrarPlato(
            "Akoume", 
            "Harina de maiz fermentada, agua, sal.",
            "Proceso de fermentacion de 24h seguido de coccion con batido vigoroso para desarrollar redes elasticas.",
            92, 
            7, 
            false
        );
    }

    function registrarPlato(
        string memory _nombre, 
        string memory _ingredientes,
        string memory _preparacion,
        uint256 _elasticidad, 
        uint256 _acidez,
        bool _palma
    ) public {
        require(bytes(_nombre).length > 0, "Nombre requerido");
        totalRegistros++;
        registroCulinario[totalRegistros] = Plato({
            nombre: _nombre,
            ingredientes: _ingredientes,
            preparacion: _preparacion,
            elasticidadMasa: _elasticidad,
            nivelAcidez: _acidez,
            usaAceiteDePalma: _palma,
            likes: 0,
            dislikes: 0
        });
    }

    function darLike(uint256 _id) public {
        require(_id > 0 && _id <= totalRegistros, "ID invalido");
        registroCulinario[_id].likes++;
    }

    function darDislike(uint256 _id) public {
        require(_id > 0 && _id <= totalRegistros, "ID invalido");
        registroCulinario[_id].dislikes++;
    }
}
