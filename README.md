class SystemeExpert:
    def __init__(self):
        # التمرين 1: تهيئة القوائم
        self.faits = []
        self.regles = []
        self.historique = [] 
    # --- Gestion des faits ---
    def afficheFaits(self):
        print("Base des faits :", self.faits)
    def ajouteFait(self, fait):
        if fait not in self.faits:
            self.faits.append(fait)
    def initDBs(self):
        self.faits = []
        self.regles = []
        self.historique = []
    def afficheRegles(self):
        print("Base des règles :")
        for i, regle in enumerate(self.regles):
            print(f"{i + 1}: IF {regle[0]} THEN {regle[1]}")
    def ajouteRegle(self, conditions, consequence):
        self.regles.append([conditions, consequence])
    def conditionsRegle(self, regle):
        return regle[0]
    def consequenceRegle(self, regle):
        return regle[1]
    def satisfaitUneCondition(self, regle, le_fait):
        return le_fait in self.conditionsRegle(regle)
    def satisfaitConditions(self, regle):
        for cond in self.conditionsRegle(regle):
            if cond not in self.faits:
                return False
        return True
    def chainageAvantSimple(self, faitsInitiaux, regles=None):
        if regles is None:
            regles = self.regles  
        self.faits = list(faitsInitiaux)
        self.historique = []
        cycle = 1
        changement = True
        while changement:
            changement = False
            for i, regle in enumerate(regles):
                consequence = self.consequenceRegle(regle)
                if self.satisfaitConditions(regle) and consequence not in self.faits:
                    self.ajouteFait(consequence)
                    self.historique.append({
                        "cycle": cycle,
                        "regle": i + 1,
                        "nouveau_fait": consequence
                    })
                    changement = True
                    cycle += 1
        return self.faits
    def trace(self):
        print("\n--- Trace de l'exécution ---")
        if not self.historique:
            print("Aucune règle n'a été déclenchée.")
        for etape in self.historique:
            print(f"Cycle {etape['cycle']}: Règle {etape['regle']} déclenchée -> Nouveau fait: {etape['nouveau_fait']}")
if __name__ == "__main__":
    sa = SystemeExpert()
    sa.ajouteRegle(["Responsabilité", "Langue-facile", "Néerlandais-parlé"], "Dynamique")
    sa.ajouteRegle(["Dynamique", "Motivation"], "Employable")
    faits_initiaux = ["Responsabilité", "Langue-facile", "Néerlandais-parlé", "Motivation"]
    print("Démarrage du chainage avant...")
    resultat = sa.chainageAvantSimple(faits_initiaux)
    sa.afficheFaits()
    sa.trace()
