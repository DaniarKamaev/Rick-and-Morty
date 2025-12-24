//
//  Untitled.swift
//  tect
//
//  Created by а on 23.12.2025.
//
import UIKit

final class StatusBadgeView: UIView {
    
    private let statusLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        label.textColor = .white
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let statusIndicator: UIView = {
        let view = UIView()
        view.layer.cornerRadius = 4
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupView() {
        backgroundColor = .tertiarySystemBackground
        layer.cornerRadius = 12
        
        addSubview(statusIndicator)
        addSubview(statusLabel)
        
        NSLayoutConstraint.activate([
            statusIndicator.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 12),
            statusIndicator.centerYAnchor.constraint(equalTo: centerYAnchor),
            statusIndicator.widthAnchor.constraint(equalToConstant: 8),
            statusIndicator.heightAnchor.constraint(equalToConstant: 8),
            
            statusLabel.leadingAnchor.constraint(equalTo: statusIndicator.trailingAnchor, constant: 8),
            statusLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -12),
            statusLabel.topAnchor.constraint(equalTo: topAnchor, constant: 8),
            statusLabel.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -8),
            
            heightAnchor.constraint(equalToConstant: 32)
        ])
    }
    
    public func configure(status: String) {
        statusLabel.text = status.capitalized
        
        switch status.lowercased() {
        case "alive":
            statusIndicator.backgroundColor = .systemGreen
            backgroundColor = .systemGreen.withAlphaComponent(0.1)
        case "dead":
            statusIndicator.backgroundColor = .systemRed
            backgroundColor = .systemRed.withAlphaComponent(0.1)
        default:
            statusIndicator.backgroundColor = .systemGray
            backgroundColor = .systemGray.withAlphaComponent(0.1)
        }
    }
}
