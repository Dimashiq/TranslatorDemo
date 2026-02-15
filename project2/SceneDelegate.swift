//
//  SceneDelegate.swift
//  project2
//
//  Created by Dinmukhammed Manap on 31.12.2025.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?


    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {

        guard let windowScene = (scene as? UIWindowScene) else { return }
        let window = UIWindow(windowScene: windowScene)
        
        // 1 создаем вьюконтроллеры
        
        let udm = UserPreferences()
        
        let profilePresenter = ProfileViewPresenter(
            service: RandomPhotoService(),
            preferences: udm
        )
        let translatorPresenter = TranslatorPresenter(
            service: TranslatorService(),
            preferences: udm
        )
        let secondVC = ProfileViewController(input: profilePresenter)
        profilePresenter.output = secondVC
        
        // first create presenter with its dependencies
        // then create vc with presenter in its init
        // then presenter.output = vc
        let firstVC = TranslatorViewController(input: translatorPresenter)
        translatorPresenter.output = firstVC

        // 2 Настраиваем вкладки(калай олар таббарда коринетинин жазамыз) (UITabBarItem)
        firstVC.tabBarItem = UITabBarItem(
            title: "Translator",
            image: UIImage(systemName: "a.square"),
            tag: 0
        )
        secondVC.tabBarItem = UITabBarItem(
            title: "Profile",
            image: UIImage(systemName: "person"),
            tag: 1
        )
        // 3 Создаём UITabBarController
        let tabBar = UITabBarController()
        // 4 Добавляем ViewControllerы в TabBar
        tabBar.viewControllers = [firstVC, secondVC]
        // 5 - Устанавливаем TabBar как rootViewController
        window.rootViewController = tabBar
        self.window = window
        window.makeKeyAndVisible()
    }

}

