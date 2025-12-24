//
//  CastomCell.swift
//  tect
//
//  Created by а on 23.12.2025.
//
import UIKit


class CharacterCell: UICollectionViewCell {
    
    private let characterImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 10
        imageView.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        imageView.backgroundColor = .systemGray5
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private let nameLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        label.textColor = .label
        label.textAlignment = .left
        label.numberOfLines = 2
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let genderImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.tintColor = .systemGray
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private let statusIndicator: UIView = {
        let view = UIView()
        view.layer.cornerRadius = 5
        view.layer.borderWidth = 2
        view.layer.borderColor = UIColor.white.cgColor
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private var imageTask: URLSessionDataTask?
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupCell()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupCell() {
        backgroundColor = .secondarySystemBackground
        layer.cornerRadius = 12
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.1
        layer.shadowOffset = CGSize(width: 0, height: 2)
        layer.shadowRadius = 4
        
        contentView.addSubview(characterImageView)
        contentView.addSubview(nameLabel)
        contentView.addSubview(genderImageView)
        characterImageView.addSubview(statusIndicator)
        
        NSLayoutConstraint.activate([
            characterImageView.topAnchor.constraint(equalTo: contentView.topAnchor),
            characterImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            characterImageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            characterImageView.heightAnchor.constraint(equalTo: characterImageView.widthAnchor),
            
            nameLabel.topAnchor.constraint(equalTo: characterImageView.bottomAnchor, constant: 8),
            nameLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
            nameLabel.trailingAnchor.constraint(equalTo: genderImageView.leadingAnchor, constant: -4),
            
            genderImageView.centerYAnchor.constraint(equalTo: nameLabel.centerYAnchor),
            genderImageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
            genderImageView.widthAnchor.constraint(equalToConstant: 20),
            genderImageView.heightAnchor.constraint(equalToConstant: 20),
            
            statusIndicator.topAnchor.constraint(equalTo: characterImageView.topAnchor, constant: 8),
            statusIndicator.trailingAnchor.constraint(equalTo: characterImageView.trailingAnchor, constant: -8),
            statusIndicator.widthAnchor.constraint(equalToConstant: 12),
            statusIndicator.heightAnchor.constraint(equalToConstant: 12)
        ])
    }
    
    public func configure(with character: Character) {
        nameLabel.text = character.name
        
        switch character.status.lowercased() {
        case "alive":
            statusIndicator.backgroundColor = .systemGreen
        case "dead":
            statusIndicator.backgroundColor = .systemRed
        default:
            statusIndicator.backgroundColor = .systemGray
        }
    
        
        switch character.gender.lowercased() {
        case "male":
            genderImageView.image = UIImage(named: "Man")
            genderImageView.tintColor = .systemBlue
        case "female":
            genderImageView.image = UIImage(named: "Woman")
            genderImageView.tintColor = .systemPink
        default:
            genderImageView.image = UIImage(systemName: "questionmark")
            genderImageView.tintColor = .systemGray
        }
        
        loadImage(from: character.image)
    }
    
    private func loadImage(from urlString: String) {
        imageTask?.cancel()
        
        guard let url = URL(string: urlString) else {
            characterImageView.image = UIImage(systemName: "person.fill")
            return
        }
        
        if let cachedImage = ImageCache.shared.image(forKey: urlString) {
            characterImageView.image = cachedImage
            
            return
        }
        
        characterImageView.image = UIImage(systemName: "person.fill")
        
        imageTask = URLSession.shared.dataTask(with: url) { [weak self] data, _, error in
            guard let self = self,
                  let data = data,
                  let image = UIImage(data: data),
                  error == nil else { return }
            
            ImageCache.shared.saveImage(image, forKey: urlString)
            
            DispatchQueue.main.async {
                self.characterImageView.image = image
            }
        }
        imageTask?.resume()
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        imageTask?.cancel()
        characterImageView.image = nil
        nameLabel.text = nil
        genderImageView.image = nil
    }
}
    

