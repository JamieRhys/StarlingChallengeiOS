//
//  TransactionCollectionViewController.swift
//  Home
//
//  Created by Jamie-Rhys Edwards on 31/12/2025.
//

import UIKit
import SnapKit
import RxSwift
import RxCocoa
import OSLog
import Core

class TransactionListCollectionView: UIView {
    private var collectionView: UICollectionView!
    private let disposeBag = DisposeBag()
    var refreshControl: UIRefreshControl
    var refreshPull: ControlEvent<Void> {
        Logger.statistics.info("Refreshing requested.")
        return refreshControl.rx.controlEvent(.valueChanged)
    }
    
    // Internal relay to handle the data stream
    private lazy var dataSource = UICollectionViewDiffableDataSource<Int, TransactionItem>(collectionView: collectionView) { collectionView, indexPath, item in
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "TransactionCell", for: indexPath) as! TransactionCell
        cell.configure(with: item)
        return cell
    }
    
    init(_ frame: CGRect = .zero, accessibilityIdentifier: String) {
        self.refreshControl = UIRefreshControl()
        
        super.init(frame: frame)
        
        self.accessibilityIdentifier = accessibilityIdentifier
        setupCollectionView()
    }
    
    required init?(coder: NSCoder) { fatalError("init") }

    private func setupCollectionView() {
        let config = UICollectionLayoutListConfiguration(appearance: .plain)
        let layout = UICollectionViewCompositionalLayout.list(using: config)
        
        collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.scrollsToTop = true
        collectionView.alwaysBounceVertical = true
        collectionView.addSubview(refreshControl)
        addSubview(collectionView)
        
        collectionView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        collectionView.register(TransactionCell.self, forCellWithReuseIdentifier: "TransactionCell")
    }
    
    func bind(to source: Observable<[TransactionItem]>) {
        source
            .observe(on: MainScheduler.instance)
            .subscribe(
                onNext: { [weak self] items in
                var snapshot = NSDiffableDataSourceSnapshot<Int, TransactionItem>()
                snapshot.appendSections([0])
                snapshot.appendItems(items)
                self?.dataSource.apply(snapshot, animatingDifferences: true)
            })
            .disposed(by: disposeBag)
        }
}
