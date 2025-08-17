//
//  DetailView+Layout.swift
//  TestiOsMiriam
//
//  Created by Miriam Morales on 17/08/25.
//
import UIKit

extension DetailView {
    func addViews() {
        self.addSubview(buttonBack)
        self.addSubview(labelTitleHeader)
        self.addSubview(labelStatus)
        self.addSubview(labelNameCharacter)
        self.addSubview(imageCharacter)
        self.addSubview(labelLocation)
        self.addSubview(labelValueLocation)
        self.addSubview(labelSpecies)
        self.addSubview(labelValueSpecies)
        self.addSubview(labelGender)
        self.addSubview(labelValueGender)
        self.addSubview(labelNumberEpisode)
        self.addSubview(labelValueNumberEpisode)
    }
    
    func setupConstraints() {
        NSLayoutConstraint.activate([
            
            buttonBack.topAnchor.constraint(equalTo: labelTitleHeader.centerYAnchor),
            buttonBack.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 20),
            buttonBack.heightAnchor.constraint(equalToConstant: 15),
            buttonBack.widthAnchor.constraint(equalToConstant: 15),
            
            labelTitleHeader.topAnchor.constraint(equalTo: self.topAnchor),
            labelTitleHeader.leadingAnchor.constraint(equalTo: buttonBack.trailingAnchor, constant: 20),
            labelTitleHeader.trailingAnchor.constraint(equalTo: self.trailingAnchor),
            labelTitleHeader.heightAnchor.constraint(equalToConstant: 120),
            
            labelStatus.topAnchor.constraint(equalTo: labelTitleHeader.bottomAnchor, constant: 12),
            labelStatus.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 20),
            labelStatus.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -20),
            labelStatus.heightAnchor.constraint(equalToConstant: 25),
            
            labelNameCharacter.topAnchor.constraint(equalTo: labelStatus.bottomAnchor, constant: 12),
            labelNameCharacter.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 20),
            labelNameCharacter.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -20),
            labelNameCharacter.heightAnchor.constraint(equalToConstant: 25),
            
            imageCharacter.topAnchor.constraint(equalTo: labelNameCharacter.bottomAnchor, constant: 12),
            imageCharacter.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 20),
            imageCharacter.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -20),
            imageCharacter.heightAnchor.constraint(equalToConstant: 250),
            
            labelLocation.topAnchor.constraint(equalTo: imageCharacter.bottomAnchor, constant: 12),
            labelLocation.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 20),
            labelLocation.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -20),
            labelLocation.heightAnchor.constraint(equalToConstant: 25),
            
            labelValueLocation.topAnchor.constraint(equalTo: labelLocation.bottomAnchor, constant: 8),
            labelValueLocation.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 20),
            labelValueLocation.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -20),
            labelValueLocation.heightAnchor.constraint(equalToConstant: 25),
            
            labelSpecies.topAnchor.constraint(equalTo: labelValueLocation.bottomAnchor, constant: 12),
            labelSpecies.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 20),
            labelSpecies.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -20),
            labelSpecies.heightAnchor.constraint(equalToConstant: 25),
            
            labelValueSpecies.topAnchor.constraint(equalTo: labelSpecies.bottomAnchor, constant: 8),
            labelValueSpecies.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 20),
            labelValueSpecies.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -20),
            labelValueSpecies.heightAnchor.constraint(equalToConstant: 25),
            
            labelGender.topAnchor.constraint(equalTo: labelValueSpecies.bottomAnchor, constant: 12),
            labelGender.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 20),
            labelGender.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -20),
            labelGender.heightAnchor.constraint(equalToConstant: 25),
            
            labelValueGender.topAnchor.constraint(equalTo: labelGender.bottomAnchor, constant: 8),
            labelValueGender.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 20),
            labelValueGender.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -20),
            labelValueGender.heightAnchor.constraint(equalToConstant: 25),
            
            labelNumberEpisode.topAnchor.constraint(equalTo: labelValueGender.bottomAnchor, constant: 12),
            labelNumberEpisode.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 20),
            labelNumberEpisode.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -20),
            labelNumberEpisode.heightAnchor.constraint(equalToConstant: 25),
            
            labelValueNumberEpisode.topAnchor.constraint(equalTo: labelNumberEpisode.bottomAnchor, constant: 8),
            labelValueNumberEpisode.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 20),
            labelValueNumberEpisode.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -20),
            labelValueNumberEpisode.heightAnchor.constraint(equalToConstant: 25),
            
        ])
    }
}

