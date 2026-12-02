class HomeController < ApplicationController
  def index
    @profile = {
      name: "がくと",
      role: "Webエンジニアになる人",
      bio: "Ruby on Railsを用いたアプリを開発しています。まだコードは理解できていないですが、毎日インプットアウトプットを繰り返していく意識を心がけます。",
      location: "福岡県北九州市",
      skills: [ "HTML", "CSS", "Ruby", "Ruby on Rails" ]
    }
  end
end
