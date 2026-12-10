Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916832;
	b=RlQ2ypV32sIVi9lta+a227UcW1MUzjcJcuQ6t3v0xyJcXHrkPd4EM9iy/vnPgcarew5Z
	 QLsgPQF6vfNvefSs3s6sB1otBHT4ziwZJwM29RMGmfvAi+fDgWeD3tXNUYOecFN7ELdId
	 iqOM/433ATIrDYx9Q4VJHhh7tji53o/iTcDpuyxkSYHP0RND/iWsLinkhw4vx1kxEJ281
	 /gI/UIqdtBiY4GqhGdZscn9YrvsESXqV/rb34r010oBTlWbtyx965vBzyMUjVJCbku4BO
	 rkeTcV9ZIfeipHPuLG55y7pVNlAYXkemQn+xo/n9wV/J4prS5yMbzCZdUd8bdv3vxmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916832;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Q3vjUl458Ul1hgf30+YDyqKN6aOb2o2IDP7tYHNNb3k=;
	b=mxHCKGiaxIbc34HUGVN3Yw/fdr0oZQvXQ0aBQ02LExCfgxEVNcGpQLqwqg2pbJXh7RcB
	 I4sHnbOBHPIDcaElF0lMy2ChmjQ6vq5wmvBWR+iElkfL3C+57pODJAe2/JAOSJsIhqPQQ
	 z6Po12RX4cAZS+AKTRKX3jpddfo4nK/mG9ZUmPlfD467eqHSR2u2VS364uvLHysMyspQJ
	 jmgtc1eVzueg+A7K/gt2EvycYMei/5CRUPzH9Gb+g+LEki0NVcuenCxNsZYp79Kb1B/I1
	 fTX03SEoxdVQFECzr5p4z8pJ0QAHHwwJZJKm1e6fJziVDJPFrzBYqON0WHdFOXosvIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="fdzG/fYq";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="KRsO+6/A";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C85606A33B
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 15:33:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71C85606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fdzG/fYq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KRsO+6/A
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADUdoX2509800
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 15:33:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Q3vjUl458Ul1hgf30+YDyqKN6aOb2o2IDP7tYHNNb3k=; b=fdzG/fYqxXCJZwnv
	tZpo1EzPgR8OlsB9eNt4eSYilDsk0E+BzT6PPC84dq8fGodDkTCOekPpR2ckWzAF
	eCmHuBdyf24PXHe+bgpQVz1n2JLCyDjhYn5JahP4EkDQP9gksF6af8SA1ca4hoUm
	QmlW1uPtyVdmhqtRTTZGU+YrefmwegB3HuS9nom97xo/vk8MN7+ZS93KtKIOspiu
	4Hlczi/SAMPN53zOKvwcynb6c8QqwWVK28S8z+qyTkidXvOAfO5sDQbXjOVfNpln
	PaOToTZ6GOfcbtIs5/wh/L64oJVMX3rPSxig71TDV2NW0nKrvqlAFZVhBmQpZhrg
	/KZYdw==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw1egh7b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 15:33:51 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f0282786c5so187329e0c.2
        for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 07:33:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916831; x=1797521631; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q3vjUl458Ul1hgf30+YDyqKN6aOb2o2IDP7tYHNNb3k=;
        b=KRsO+6/AdSX4fdipDhhbP6SK30FU/YQ4Rg2H/EzGpIBjFdbrMRMzRsY6SNVjg5YITL
         EzfFXHQphOSSFHyo1HF7Vx2rwMwIAFNTvlcqC7ejfI1k7t7xJY9zq0SVbNfPvbv8H8v8
         k8ngl+RsYqyAYbD+Q6B7GQkc3ymZ2MfgwMdFfvtQtm3GLNBH+2sGLBnnkf6K50ulpcCp
         hzSmSrLTdT8nHNFIBIDpMIecJQezSuqREviFQZ8+fhZ6Z114HGSz+qwfFHkazz4GA8ak
         12BoaAZog2O8hR/YrbNGTGd/SV+Sc0PQbKQQDF4+vcqbfHKqpbbeTYpRtcunvdU4sWZE
         VYew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916831; x=1797521631;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q3vjUl458Ul1hgf30+YDyqKN6aOb2o2IDP7tYHNNb3k=;
        b=2WoTfDkM1zEdq/uGsJS3Pu4bd0+dmOkETB+Nz9UGmsVwZApxGA0VAnn5MywiMmDnC+
         hUbvWdCueSpAMFZ7woAol871E+/HxtROr5+OGZ6gkL9O9N3ETIh25/X/1ze4/7ckyS33
         3PhhJxTxIJa3XNmsM4Jy4mGKoNbdnzxJLsyrA7DkUxhoQYVWerbP2c4boiIqT5KxYgP9
         R0A5i9FpC51KKGi/dVmvdqPbjx27DhjQAKIRf1TiLH2z3bktcSvGS0q/2BjQWRS8uOQ6
         keL6MxR7LM8GaB6avSVCT7+7OEN6b199FBc0+e+q0kpl8FhiPqOhthxn3q1NLBq47Xea
         rfuQ==
X-Forwarded-Encrypted: i=1; AL+hErEfjt7Z1XGVhJ8+eBvgFbxT7iLewS/Iq6JVO1rlRqgDAiYbAfhxyFt5ReaYCRnQGBULYnmrLGZRooxiRz89chhq@vger.kernel.org
X-Gm-Message-State: AB4q+uEg6voLWTIR/P0wKSmToWx1s69c3wOU1wjN8f03W7F01geHNwUa
	bOt/kE1yuuMFiIaYkX7UGmVTRaba4T49a0UMFUS3HHqeneGWwQKjR0Dv7IxEw+X76FCqmBquaWT
	6x0gIwED2FfU0sdqiqegqjTgDEL5v6mvQGeOOJGcrHABwUFX7XzpxAyoKTVeYHEDnsU9YE6pG
X-Gm-Gg: AZFdTZcvVsZXLcOGgBq8L30HnMNfnYpNJ3ABIcyvPgf9DyZAZVXRchGnIcEtqcjpCPu
	pSJCXSiEywy/Ho0qeikDt8zEnEnzWwPFGz69Q3aHDoBU6nnJdcTaOq7PNTp6MCwz5g74xT95cqn
	U2a0oW3LvqHWHBk0pGhFYO8eWYquhpybrJmBmTP2AbJ2JCOfDNA8YTyS6V+ZFwjGq3IeBaRfSlu
	EO7ZttdhJVkr2BBoO7696pQ5hHlTulWgyM8C5Z/mN8h4p3RC8dhZIl0TuJqF5+7QEmNULEwDDHn
	sKaQTw20uo8xCNbDZx+Q4ISIbwgSOrOIKE+azJ6310o51B3gcaLuP2wlRoI2yCzF1lS+dVA0q3r
	9rKkBAjSctDXGuuHrhgg/tJdzBOILVflo7AQ89eFPCgomYwzUSeIAwxuQ2HBk7rBm9ROLmZQ=
X-Received: by 2002:a05:6122:6b84:20b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5f0531de186mr3709671e0c.2.1796916830817;
        Thu, 10 Dec 2026 07:33:50 -0800 (PST)
X-Received: by 2002:a05:6122:6b84:20b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5f0531de186mr3709625e0c.2.1796916830359;
        Thu, 10 Dec 2026 07:33:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c114f5sm202849766b.52.2026.12.10.07.33.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:33:48 -0800 (PST)
Message-ID: <019bf528-4bca-4c75-908e-770d93f421d6@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:33:46 +0100
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/7] arm64: dts: qcom: sc7180: Mark ADSP as non-secure
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, Vitalii Skorkin <nikroksm@mail.ru>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-2-1362e367ffa3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-2-1362e367ffa3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DLQacCNb c=1 sm=1 tr=0 ts=6b1ac65f cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=RgBw9RmQAAAA:8 a=5IUgFBPvlo_uhesPDpUA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX1w6nVS0S+aws
 OhwdM7FeWcwP6mXoqkx1XK6dKvx5UhXcTPgwJmb1YkrCB58oxJMmur8+x++wShCH0mu/X4CeKyl
 iouZuJxtNiLs571L6ZhXh9klx+XiPuU=
X-Proofpoint-ORIG-GUID: iwOWf78i8VBXdtjbwiQJx6_m0suNLt20
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfXwfcDDxqYvRzo
 nMqOPJxU1v3SH6xMhwaakP+nBJEIkxZvzsno+rbUcKowaUX9MQtliolQ7GVwLQOBoWWj3ypeeEs
 iiu0JuCltPEzUPBVwK0eB5a0YVWHc6qWvG6tW6J8aFXEBx8ZqfpiCTd4dUUtHj7au6b9KE+OadD
 Noj6Y5kuz7dhVSyfjOY8SRBwdfdqGUjtGi8CuBYRRoiPN4HmwOzeg8UzfEhn546gigPcufJ3boL
 O+zAzyzukHrAjA0NeuzyJU07Y2e6i83T43HUQk9OWt1/OOm9uJiKlgFAiZLHFAdO4rIvZVJhzUD
 GMmUPeMcMt6H8YVkQA/Y4NmJEhYWffXkid9aPVmitDAnwuW8W1POo1SeCuQqukVTnNoRcSdAHoC
 0cHhuCxIWGOP7SRuecJ2L2/wjhLhDRLdML9vbBEQkRVpO6skeBwMGUlQDUa7IoCWlIlbBiJap1X
 dgQNHaTTQamrwHkXkGg==
X-Proofpoint-GUID: iwOWf78i8VBXdtjbwiQJx6_m0suNLt20
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 suspectscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061

On 12/9/26 11:07 PM, Erikas Bitovtas wrote:
> From: Vitalii Skorkin <nikroksm@mail.ru>
> 
> Mark SC7180 as non-secure so user can run arbitrary programs in
> non-secure contexts on it.

Have you tested that to work?

Konrad
