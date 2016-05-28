exec {
   "apt-get update" : path => "/usr/bin"
}

package { "clang" :
    ensure => present ,
    require => Exec["apt-get update"]
}
