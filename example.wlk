class Universidad {
  var property provincia
  var property honorarioRecomendable   
}

class Profesional {
  var property universidad 
  method honorarioPorHora() 
  method provinciaEnLaQuePuede()
}

class ProfesionalVinculado inherits Profesional {
  /*Metodos*/
  override method provinciaEnLaQuePuede() = universidad.provincia()
  override method honorarioPorHora() = universidad.honorarioRecomendable() 
}

class ProfesionalAsociado inherits Profesional {
  /*Metodos*/
  override method provinciaEnLaQuePuede() = #{"Entre Ríos", "Santa Fe", "Corrientes"}
  override method honorarioPorHora() = 3000
}

class ProfesionalLibre inherits Profesional {
  var property provinciaEnLaQuePuede = #{}
  var property honorarioPorHora 
}

class Empresa {
  var property profesionales = #{}
  var property honorarioReferencia

  /*Metodos*/
  method cuantosEstudiaron(unaUniversidad) = profesionales.count({p => p.universidad() == unaUniversidad})
  method profesionalesCaros() = profesionales.filter({p => p.honorarioPorHora() > honorarioReferencia})
  method universidadesFormadoras() = profesionales.map({p => p.universidad()}).asSet()
  method profesionalMásBarato() = profesionales.min({p => p.honorarioPorHora()})
  method genteAcotada() = profesionales.all({p => p.provinciaEnLaQuePuede().size() <= 3})  
}

