void main(){
	var pagamento = Pagamento();

	pagamento.pagar(TipoPagamento.PIX);
}

// enum TipoPagamento{
// 	PIX, BOLETO, CARTAO;
// }

// extension ExtensionTipoPagamento on TipoPagamento{
// 	String toValue(){

// 		Map mapa = {
// 			TipoPagamento.PIX: 'Pix',
// 			TipoPagamento.BOLETO: 'Boleto',
// 			TipoPagamento.CARTAO: 'Cartao',
// 		};

// 		return mapa[this];
// 	}
// }

enum TipoPagamento{
	
	PIX('Pix'), BOLETO('Boleto'), CARTAO('Cartao');

	final String value;
	const TipoPagamento(this.value);

}

class Pagamento{

	void pagar(TipoPagamento tipoPagamento){

		if(tipoPagamento.value == 'Pix'){
			print('Pagando com pix...');
		} else if(tipoPagamento == TipoPagamento.BOLETO){
			print('Pagando com ${tipoPagamento.value}...');
		// } else if(tipoPagamento == TipoPagamento.BOLETO){
		// 	print('Pagando com ${tipoPagamento.toValue()}...');
		}else if(tipoPagamento.value == "Cartao"){
			print('Pagando com cartão...');
		}
	}

	// void pagar(TipoPagamento tipoPagamento) {
	// 	switch (tipoPagamento) {
	// 		case TipoPagamento.PIX:
	// 			print('Pagando com Pix...');
	// 			break;
	// 		case TipoPagamento.BOLETO:
	// 			print('Pagando com Boleto...');
	// 			break;
	// 		case TipoPagamento.CARTAO:
	// 			print('Pagando com Cartão...');
	// 			break;
	// 	}
}


