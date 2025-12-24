//
//  Untitled.swift
//  tect
//
//  Created by а on 23.12.2025.
//
import UIKit

final class CharacterDetailViewController: UIViewController {
    
    private let character: Character
    
    private let characterImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.backgroundColor = .systemGray5
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private let infoContainer: UIView = {
        let view = UIView()
        view.backgroundColor = .systemBackground
        view.layer.cornerRadius = 20
        view.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let nameLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 28, weight: .bold)
        label.textColor = .label
        label.textAlignment = .center
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let statusView: StatusBadgeView = {
        let view = StatusBadgeView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let speciesLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18, weight: .medium)
        label.textColor = .secondaryLabel
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private var imageTask: URLSessionDataTask?
    
    init(character: Character) {
        self.character = character
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        configureWithCharacter()
        loadCharacterImage()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.navigationBar.tintColor = .white
        navigationController?.navigationBar.titleTextAttributes = [.foregroundColor: UIColor.white]
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        navigationController?.navigationBar.tintColor = nil
        navigationController?.navigationBar.titleTextAttributes = nil
    }
    
    private func setupUI() {
        view.backgroundColor = .systemBackground
        
        let appearance = UINavigationBarAppearance()
        appearance.configureWithTransparentBackground()
        appearance.titleTextAttributes = [.foregroundColor: UIColor.white]
        navigationItem.standardAppearance = appearance
        navigationItem.scrollEdgeAppearance = appearance
        navigationController?.navigationBar.tintColor = .white
        
        setupViews()
        setupConstraints()
    }
    
    private func setupViews() {
        view.addSubview(characterImageView)
        view.addSubview(infoContainer)
        
        infoContainer.addSubview(nameLabel)
        infoContainer.addSubview(statusView)
        infoContainer.addSubview(speciesLabel)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            characterImageView.topAnchor.constraint(equalTo: view.topAnchor),
            characterImageView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            characterImageView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            characterImageView.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.5),
            
            infoContainer.topAnchor.constraint(equalTo: characterImageView.bottomAnchor, constant: -20),
            infoContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            infoContainer.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            infoContainer.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            nameLabel.topAnchor.constraint(equalTo: infoContainer.topAnchor, constant: 30),
            nameLabel.leadingAnchor.constraint(equalTo: infoContainer.leadingAnchor, constant: 20),
            nameLabel.trailingAnchor.constraint(equalTo: infoContainer.trailingAnchor, constant: -20),
            
            statusView.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 12),
            statusView.centerXAnchor.constraint(equalTo: infoContainer.centerXAnchor),
            
            speciesLabel.topAnchor.constraint(equalTo: statusView.bottomAnchor, constant: 8),
            speciesLabel.centerXAnchor.constraint(equalTo: infoContainer.centerXAnchor),
            speciesLabel.leadingAnchor.constraint(greaterThanOrEqualTo: infoContainer.leadingAnchor, constant: 20),
            speciesLabel.trailingAnchor.constraint(lessThanOrEqualTo: infoContainer.trailingAnchor, constant: -20)
        ])
    }
    
    private func configureWithCharacter() {
        nameLabel.text = character.name
        speciesLabel.text = character.species
        statusView.configure(status: character.status)
    }
    
    private func loadCharacterImage() {
        guard let url = URL(string: character.image) else {
            characterImageView.image = UIImage(systemName: "person.fill")
            return
        }
        
        if let cachedImage = ImageCache.shared.image(forKey: character.image) {
            characterImageView.image = cachedImage
            return
        }
        
        characterImageView.image = UIImage(systemName: "person.fill")
        
        imageTask = URLSession.shared.dataTask(with: url) { [weak self] data, _, error in
            guard let self = self,
                  let data = data,
                  let image = UIImage(data: data),
                  error == nil else { return }
            
            ImageCache.shared.saveImage(image, forKey: self.character.image)
            
            DispatchQueue.main.async {
                UIView.transition(with: self.characterImageView,
                                duration: 0.3,
                                options: .transitionCrossDissolve,
                                animations: {
                                    self.characterImageView.image = image
                                })
            }
        }
        imageTask?.resume()
    }
}

