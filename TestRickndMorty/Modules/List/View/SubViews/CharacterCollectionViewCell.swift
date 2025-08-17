//
//  CharacterCollectionViewCell.swift
//  TestiOsMiriam
//
//  Created by Miriam Morales on 15/08/25.
//

import SDWebImageWebPCoder
import UIKit

class CharacterCollectionViewCell: UICollectionViewCell {

    static let NAME = "CharacterCollectionViewCell"

    let imageCharacter: UIImageView = {
        let image = UIImageView()
        image.contentMode = .scaleAspectFit
        image.clipsToBounds = true
        image.translatesAutoresizingMaskIntoConstraints = false
        return image
    }()

    let titleLabel: UILabel = {
        let label = UILabel()
        label.numberOfLines = 2
        label.textAlignment = .left
        label.textColor = .cyan
        label.font = UIFont(name: "HelveticaNeue-Light", size: 28)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    let viewStatus: UIView = {
        let view = UIView()
        view.backgroundColor = .clear
        view.layer.cornerRadius = view.frame.height / 2
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    let contenedor: UIView = {
        let view = UIView()
        view.backgroundColor = .clear
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func prepareForReuse() {
        super.prepareForReuse()

        imageCharacter.image = nil
        titleLabel.text = nil
        viewStatus.backgroundColor = .clear
    }
    override func layoutSubviews() {
        super.layoutSubviews()
        contentView.layer.cornerRadius = 18
        contentView.layer.masksToBounds = true
        contenedor.layer.cornerRadius = 18
        contenedor.layer.masksToBounds = true
        contentView.layer.borderColor = #colorLiteral(red: 0.1764705926, green: 0.4980392158, blue: 0.7568627596, alpha: 1)
        contentView.layer.borderWidth = 1
        viewStatus.layer.cornerRadius = viewStatus.frame.height / 2
    }

    func setup() {

        contentView.addSubview(contenedor)
        contenedor.addSubview(imageCharacter)
        contentView.addSubview(titleLabel)
        contenedor.addSubview(viewStatus)

        NSLayoutConstraint.activate([

            // Contenedor de imagen
            contenedor.topAnchor.constraint(equalTo: contentView.topAnchor),
            contenedor.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor
            ),
            contenedor.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor
            ),
            contenedor.heightAnchor.constraint(
                equalTo: contentView.heightAnchor,
                multiplier: 2 / 3
            ),

            imageCharacter.topAnchor.constraint(equalTo: contenedor.topAnchor),
            imageCharacter.leadingAnchor.constraint(equalTo: contenedor.leadingAnchor),
            imageCharacter.trailingAnchor.constraint(equalTo: contenedor.trailingAnchor),
            imageCharacter.bottomAnchor.constraint(equalTo: contenedor.bottomAnchor),

            titleLabel.topAnchor.constraint(equalTo: contenedor.bottomAnchor, constant: 8),
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
            titleLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),

            viewStatus.topAnchor.constraint(
                equalTo: contentView.topAnchor,
                constant: 8
            ),
            viewStatus.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor,
                constant: 8
            ),
            viewStatus.widthAnchor.constraint(equalToConstant: 14),
            viewStatus.heightAnchor.constraint(equalToConstant: 14),

        ])
    }

    func configurar(image: String?, titulo: String?, valor: String?) {

        titleLabel.text = titulo ?? ""
        switch valor?.lowercased() {
        case "alive":
            viewStatus.backgroundColor = .systemGreen
        case "dead":
            viewStatus.backgroundColor = .systemRed
        case "unknown":
            viewStatus.backgroundColor = .systemYellow
        default:
            viewStatus.backgroundColor = .lightGray
        }

        if let imagenString = image, let url = URL(string: imagenString),
            UIApplication.shared.canOpenURL(url)
        {

            imageCharacter.sd_setImage(
                with: url,
                placeholderImage: UIImage(
                    named: "userDefault",
                    in: .localTest,
                    with: nil
                )
            )

        }

    }
}
