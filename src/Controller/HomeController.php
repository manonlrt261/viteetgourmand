<?php
// src/Controller/HomeController.php
namespace App\Controller;

use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Response;

// Classe qui gère les fonctions de la page d'accueil
// AbstractController -> Controller Symfony qui génère des fonctions qui seront souvent utilisé dans le projet
class HomeController extends AbstractController
{
    
    public function show(): Response
    {
        $number = random_int(0, 100);

        return $this->render('home/home.html.twig', [
            'number' => $number,
        ]);
    }
}