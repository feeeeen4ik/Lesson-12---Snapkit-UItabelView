//
//  ViewController.swift
//  Lesson 12 - Snapkit UItabelView
//
//  Created by Феликс on 04.11.2025.
//

import UIKit
import SnapKit

class AlbumInformationViewController: UIViewController {
    
    let artistImage = UIImageView()
    let artistAlbumLabel = UILabel()
    
    var artist: Artist!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .systemBackground
        
        setupUI()
        
    }
    
    func setupUI() {
        
        artistImage.image = UIImage(named: artist.picture)
        artistImage.layer.cornerRadius = 20
        artistImage.clipsToBounds = true
        artistImage.contentMode = .scaleAspectFit
        view.addSubview(artistImage)
        
        artistAlbumLabel.text = artist.album
        artistAlbumLabel.textAlignment = .center
        artistAlbumLabel.font = .boldSystemFont(ofSize: 20)
        view.addSubview(artistAlbumLabel)
        
        artistImage.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(100)
            make.centerX.equalToSuperview()
            make.height.equalTo(400)
            make.width.equalTo(300)
        }
        
        artistAlbumLabel.snp.makeConstraints { make in
            make.top.equalTo(artistImage.snp.bottom).offset(30)
            make.leading.equalToSuperview().offset(16)
            make.trailing.equalToSuperview().offset(-16)
        }
    }
}

