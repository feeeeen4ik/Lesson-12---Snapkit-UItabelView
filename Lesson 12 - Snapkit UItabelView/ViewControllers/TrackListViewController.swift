//
//  TrackListViewController.swift
//  Lesson 12 - Snapkit UItabelView
//
//  Created by Феликс on 04.11.2025.
//

import UIKit
import SnapKit

class TrackListViewController: UITableViewController {
    
    let artists = Artist.getArtists()

    override func viewDidLoad() {
        super.viewDidLoad()

    }

    // MARK: - Table view data source

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        artists.count
    }

    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell(style: .default, reuseIdentifier: "Cell")
        let artist = artists[indexPath.row]
        
        let artistImage = UIImageView()
        artistImage.image = UIImage(named: artist.picture)
        artistImage.layer.cornerRadius = 15
        artistImage.clipsToBounds = true
        cell.addSubview(artistImage)
        
        let artistNameLabel = UILabel()
        artistNameLabel.text = artist.name
        artistNameLabel.font = .boldSystemFont(ofSize: 20)
        artistNameLabel.textAlignment = .center
        cell.addSubview(artistNameLabel)
        
        let albumNameLabel = UILabel()
        albumNameLabel.text = artist.album
        albumNameLabel.textAlignment = .center
        cell.addSubview(albumNameLabel)
        
        artistImage.snp.makeConstraints { make in
            make.leading.equalToSuperview().offset(16)
            make.centerY.equalToSuperview()
            make.height.width.equalTo(130)
        }
        
        artistNameLabel.snp.makeConstraints { make in
            make.leading.equalTo(artistImage.snp.trailing).offset(16)
            make.trailing.equalToSuperview().offset(-16)
            make.top.equalTo(artistImage).offset(20)
        }
        
        albumNameLabel.snp.makeConstraints { make in
            make.top.equalTo(artistNameLabel).offset(40)
            make.leading.trailing.equalTo(artistNameLabel)
        }

        return cell
    }
    
    override func tableView(_ tableView: UITableView,didSelectRowAt indexPath: IndexPath) {
        let vc = AlbumInformationViewController()
        vc.artist = artists[indexPath.row]
        
        navigationController?.show(vc, sender: self)
        
    }
    
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        150
    }


}
