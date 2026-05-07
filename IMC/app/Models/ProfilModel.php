<?php

namespace App\Models;

use CodeIgniter\Model;

class ProfilModel extends Model
{
    protected $table = 'profils';
    protected $primaryKey = 'id';
    protected $allowedFields = ['user_id', 'taille', 'poids', 'imc_initial', 'id_objectif'];
    protected $validationRules = [
        'user_id'    => 'required|integer',
        'taille'     => 'required|decimal',
        'poids'      => 'required|decimal',
        'imc_initial'=> 'required|decimal',
        'id_objectif'=> 'required|integer'
    ];

    public function insertProfil($data)
    {
        return $this->insert($data);
    }
    /**
     * CalculerIMC accepte maintenant deux arguments: taille et poids.
     * Taille attendue en cm ou en m (si >3 on la convertit en m).
     */
    public function CalculerIMC($taille, $poids)
    {
        $taille = (float) $taille;
        $poids = (float) $poids;

        if ($taille <= 0 || $poids <= 0) {
            throw new \InvalidArgumentException('Taille et poids doivent être supérieurs à zéro.');
        }

        if ($taille > 3) {
            $taille /= 100;
        }

        return $poids / ($taille * $taille);
    }
}
