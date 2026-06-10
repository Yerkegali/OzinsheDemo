//
//  MovieTableViewCell.swift
//  OzinsheDemo
//
//  Created by Yerkegali Abubakirov on 17.04.2026.
//

import UIKit
import SnapKit

class MovieTableViewCell: UITableViewCell {

    lazy var posterImageView = {
        let imgView = UIImageView()
        imgView.image = UIImage(named: "Image")
        imgView.contentMode = .scaleAspectFill
        imgView.layer.cornerRadius = 8
        imgView.clipsToBounds = true
        return imgView
    }()
    
    lazy var titleLabel = {
        let label = UILabel()
        label.text = "Қызғалдақтар мекені"
        label.font = UIFont(name: "SFProDisplay-Bold", size: 14)
        label.textColor = UIColor(named: "111827")
        return label
    }()
    
    lazy var subtitleLabel = {
        let label = UILabel()
        label.text = "2020 • Телехикая • Мультфильм"
        label.font = UIFont(name: "SFProDisplay-Regular", size: 12)
        label.textColor = UIColor(named: "9CA3AF")
        return label
    }()
    
    lazy var playView = {
        let view = UIView()
        let imageView = UIImageView(image: UIImage(named: "Play-Filled"))
        let label = UILabel()
        label.text = "Қарау"
        label.font = UIFont(name: "SFProDisplay-Bold", size: 12)
        label.textColor = UIColor(named: "9753F0")
        view.backgroundColor = UIColor(named: "F8EEFF")
        view.layer.cornerRadius = 8
        
        view.addSubview(imageView)
        view.addSubview(label)
        
        imageView.snp.makeConstraints { make in
            make.left.equalToSuperview().inset(12)
            make.centerY.equalTo(view)
            make.size.equalTo(16)
        }
        
        label.snp.makeConstraints { make in
            make.left.equalTo(imageView.snp.right).offset(4)
            make.centerY.equalTo(imageView)
            make.right.equalToSuperview().inset(12)
        }
        
        return view
    }()
    
    lazy var bottomView = {
        let view = UIView()
        view.backgroundColor = UIColor(named: "D1D5DB")
        return view
    }()
    
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func setupUI() {
        [posterImageView, titleLabel, subtitleLabel, playView, bottomView].forEach {
            contentView.addSubview($0)
        }

        posterImageView.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(24)
            make.left.equalToSuperview().offset(24)
            make.height.equalTo(104)
            make.width.equalTo(71)
        }
        
        titleLabel.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(24)
            make.left.equalTo(posterImageView.snp.right).offset(17)
            make.right.equalToSuperview().inset(24)
        }
        
        subtitleLabel.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(8)
            make.left.equalTo(posterImageView.snp.right).offset(17)
            make.right.equalToSuperview().inset(24)
        }
        
        playView.snp.makeConstraints { make in
            make.top.equalTo(subtitleLabel.snp.bottom).offset(24)
            make.left.equalTo(subtitleLabel.snp.left).offset(0)
            make.height.equalTo(26)
            make.width.equalTo(80)
        }
        
        bottomView.snp.makeConstraints { make in
            make.left.equalToSuperview().offset(17)
            make.right.equalToSuperview().inset(17)
            make.bottom.equalToSuperview().inset(0)
            make.height.equalTo(1)
        }
        
        
        
        
        
    }
    
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
