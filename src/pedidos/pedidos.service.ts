import { Injectable } from '@nestjs/common';
import { PedidoApi } from '../dto/pedido-api';
import axios from 'axios';

@Injectable()
export class PedidosService {
    
        async getPedidos(): Promise<PedidoApi[]> {
            try{
                let pedidosApi = await axios
                    .get<PedidoApi[]>("https://localhost:3001/api/pedidos");
                return pedidosApi.data;
                
            }catch(error){
                return [];
            }
    }



}
