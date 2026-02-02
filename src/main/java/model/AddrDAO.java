package model;

import java.util.ArrayList;
import java.util.List;

public class AddrDAO {
	List<AddrDTO> addrlist = new ArrayList<AddrDTO>();
	
	//주소록에 등록
	public void add(AddrDTO addr) {
		addrlist.add(addr);
	}
	
	//주소록 전체 출력
	public List<AddrDTO> getAddrList() {
		return addrlist;
	}
	
	//이름으로 찾기
	public AddrDTO getadd(String username) {
		for(AddrDTO ad : addrlist) {
			if(ad.getUsername().equals(username)){
				return ad;
			}
		}
		return null;
	}
}
