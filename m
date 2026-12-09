Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832998;
	b=GZmfMT33gFb0/wEE7xT/sYrMZ/lpnTgTwJnAmzvJ7L2J6qF2g6GsDy4D2GcKkmIc1wfH
	 2UC06Vi7k1QM9QcNjiTWMvEQLEa6xWYYl165Z2oVFCwdc5+D/5YVTzeHbqXLkrjQ4YhH6
	 lKIa4eEki1iZcHjazDK81SttMvu1DMKw5smDFxQN+3Fyw/toHSYlTfjXgRqWMq6yNix62
	 AbBu5qZ23iUncTG8FpzMwRb5g+uA2j3kCAWSBcJlH5wXv1tLKL9p98gtXQ/b06tu7K3mT
	 V6ZZWvbdGsYcuMmJfcyKKKXhJE+NfJ++/HlGODk+z622Mg0lh2NeLVoq70ykZvseDNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832998;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GNhNg0hEv10FvujPtxtuJ5OiNJQj3ywejE4TXtqIM9s=;
	b=NIQL2mWWmHI4gQtL0c6aFp8gYlVqeICXrEWahHf/XGRbFVwVG3q0F67ETZyHEg7Rl9Z5
	 IES94mcv0AteQ01xeg8y7d4h9qJBkuoCDsGKmJWd2sIpetozYYpmAt7Gn4l02kI7TVWy5
	 X5+tVHuW/e8k2cNNKGON3zGS0+5fcZFEnysnrYbbmskC49AH1UbPC6TEhfZSFLjJv2M5d
	 hHjdRnD3vcMBs5NrnkxW6+HMsHgMgnlo4rhB7j9x8z+HZHbh9sFjyybI1+3X7YX+ktMKG
	 JC1p/YDcnt2K/fsjtwRKAgJsW+ZhgYpMmgvNHdRGa6pRSLt9pYgSfCdjORXUJXZ/JfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VGW2uw24;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=db4NUzzH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B56CC606A680
	for <linux-remoteproc@vger.kernel.org>; Wed,  9 Dec 2026 16:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B56CC606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VGW2uw24;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=db4NUzzH
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Ee2JM1658702
	for <linux-remoteproc@vger.kernel.org>; Wed, 9 Dec 2026 16:16:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GNhNg0hEv10FvujPtxtuJ5OiNJQj3ywejE4TXtqIM9s=; b=VGW2uw24qlvwWMWF
	ilsJMmx4oriwcUPZL2zDBEyRh98o/jN7wJ9fljU3zsjxBo5oMRdzoVONOHUpdENG
	JHfZa084D8Jd4+0LNf5OsPuvs1uSF0YuFV47fRyW9qzJVWHvtaluA9BORW2WnDXl
	ipDvEf7K6xMUVknpyre/5ynjbi+JqB+ONj2QOkC/7QtWHWsQeK/Whc4s1HtHZtti
	Kui5G5zIqSCxwieFOK5hnq0LsC7pxYfYwuEaooU6zWG2Kr9YvGtOP5ZjIwNDwarS
	c/z5YZFRZCdd87Nq4OEfT3IjwuxDJVVnYv/eorW8U6xtwyRWVozdupF1tvvbC1gB
	I2fLfQ==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv8hy8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 16:16:36 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f04ab90a90so77168e0c.3
        for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 08:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796832996; x=1797437796; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GNhNg0hEv10FvujPtxtuJ5OiNJQj3ywejE4TXtqIM9s=;
        b=db4NUzzHc3T5Bjq9CGib4Cg5sScbRAsv44+gCKHGxZPmr9OP25Ko9e2hwYk/wFxNsc
         no1zRWZkV8tKZBy03Tj/GsnhnWWatTkA3FTDAwLtha9Gtxn0de72MWO3HB/0zM4TrT/1
         6iVN/cJzRfgAv+eMn3DEZQTPbaWgr3DGR2wsUaDAY22IbENlhwc9VpgXV8xasF82nxqg
         RMJCPUEvqV2vOyUFbXm/8+T5oPpKfN2ZMFpoaGTh+bosEXNZ5HRk3tgu7nQU+tLkmmEe
         9hVGP5OmQ4GqPhE7Mnxcxlyl7vwTFXTdcl8kgQkqRrs8z5ZOoyKoYaoJCSJA6CnBR9fS
         6FVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832996; x=1797437796;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GNhNg0hEv10FvujPtxtuJ5OiNJQj3ywejE4TXtqIM9s=;
        b=XlcDSwBuEIEt8TpKoRN74H+fEeLkat8o7FTQlYNEQm2ScSjzc0KIGyOLFU1CAxSdRZ
         GApcfv4qDfU8hajfjL3FhurHQTf8aM82cDIcqMQH1AkBscukdg7bn5FvsloJGqAvL2d7
         bIBtFLb7yveUznsHJ5qELUR00vufhyonLXwRmvzKJ/EK5ZVDopcc770J71m5BmgQ4hVE
         j5KeaMlMRLUvSHsVQOLLsPnUZmd/JmONYIHkoX0RqAjtYYjePhL9omau0emojlVNKz/8
         OmwwVnJ+GNUBJ19RNDD1AlZrvkuQ23wjuAtM+F3CAlRKs48ygXk3roLFLbS8c9R4ppOI
         bcAA==
X-Gm-Message-State: AB4q+uGvtrAlSjZzhh/vnRSCKBz+n5I6V0kI+T2iDNKexGzaNT+wtj7t
	cn7lkpU7fEKd2hWdyRbRLr1ozGDExPhJSmgMNLdOqV5gW0XqVCn76pd+PYYonvnXf/98MIzAuV5
	5RQhCEYLsQMHao7HTYetrntCfqVA+6Wnr7mS5npjNcitZiTuYMl0akDBHFAJlPbVn0PyZdNvH
X-Gm-Gg: AZFdTZdgPIcvlWXNLGMbd9IXvPZSRtzarhf1FXoEHEQ33h5LWmz8egdzAvm0UfiDuhU
	KhO/e3dcaHP1ivjQibzdv5p9RwcewgYQE86c7aGfd9xk0zt+RLISzw5mrcFWDxyrG/64Iafzxlj
	/NDu8O5SXGSP6MtA7WbGRlQEHCFTv4waQYXzBwHe/ai9YrCse2QbBTQr4UU1yWZmMS8FdeO5THL
	mDiXCbo33Uf6/7modBIlkqkJXl3ID+1ZFTDmhmjLV9oSVm6BTK2tgjqRwUITbqGJLkmwoXQ4SzO
	RTpveqWOIRZ8BKoW/VgUPqdK+e1vu6mFhCmAYsPCRT5N0o0g3ilT34mNO9xM/jcJ31+LlowvHIz
	urA5m6onDMVr4sT6USuNW+Oi4RBk+NzDInuKDY863kb0RvTOipzeE91GLhUbnazBf61YW9g==
X-Received: by 2002:a05:6102:6818:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7db4fd0d665mr1057049137.0.1796832996052;
        Wed, 09 Dec 2026 08:16:36 -0800 (PST)
X-Received: by 2002:a05:6102:6818:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7db4fd0d665mr1056991137.0.1796832995482;
        Wed, 09 Dec 2026 08:16:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be65e250cdsm803268a12.4.2026.12.09.08.16.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:16:34 -0800 (PST)
Message-ID: <2cf67d82-7823-43b7-bcf5-57351b6a4b95@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:16:31 +0100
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
Subject: Re: [PATCH 4/4] remoteproc: qcom: Fix bounds check in
 wcnss_da_to_va()
To: Atul Akella <atul.akella@gmail.com>, andersson@kernel.org,
        mathieu.poirier@linaro.org, sibi.sankar@oss.qualcomm.com,
        quic_srichara@quicinc.com
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261106184312.100-1-atul.akella@gmail.com>
 <20261106184312.100-5-atul.akella@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106184312.100-5-atul.akella@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfX7XG6q+wG8Hoe
 cPNMvfrhp2Jm/tzmEu877pm9rCpDoXY50DBtwhA3sZBNSNgo4H2eVDCGMChUydUrPSpab3SlfQw
 GwumT9fza9hkDuLBFEC7tgmj01xJ4EI=
X-Proofpoint-ORIG-GUID: 9mXW4Y8_ki8UI3jDGXmCIYDeeyn40ptc
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b197ee4 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=E4ycadI1TCjYcBWHacUA:9
 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-GUID: 9mXW4Y8_ki8UI3jDGXmCIYDeeyn40ptc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfXwnjE9lC5tmOP
 RQgJRAwOslENcT7WBuoW4ytBeL5iAej0+WhknZV1A3yJjVciQUIRg1tJs/DPy94UqbMp4BlsGBE
 wcFQV1icqeeDIRQpwiQoRHT/tx3WkmiPqFVY+QlQSL/Fuz+pcwwAweIPOoUbInQjSWcTnUg/4Oe
 U9pC5xhF9eKyfIAKD+2pg4zjD0FmLxeulnSrVWJQ00wpsfS1TX16vlLTNuzO+UaEYxqFLA5FoME
 YBsqW85DBZ6ym7TSPAnrK1NsiMKgk5YZnWWRgsnYX4lU2m/b+HNZK+AGhPYB4ktnGnqd1BRsF6y
 TKo/xwdWf9dYa/TJez/umvj2zq3YjvnQzM6srkD3cxaMPUo5bR2WpwEr8BBbT6yIb0nP0TheBHh
 ZYDpGSOuJmlNOFJxubsCx3R0PRHGIZ0Qz4mOv4HPbkX55A7qf495BWnLorPEx+abWBdO047wuAy
 YpMycrhtob+pABrxNYg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090060

On 11/6/26 7:43 PM, Atul Akella wrote:
> offset is calculated as da - wcnss->mem_reloc and stored in a
> 32 bit signed int, while da and wcnss->mem_reloc are both u64.
> For a sufficiently small da, the 64bit difference is truncated
> into the 32 bit int, bypassing the offset < 0 underflow check
> with a small positive value. Additionally, offset + len >
> wcnss->mem_size can itself overflow when offset and len are both
> large, providing a second bypass.
> 
> da and len come from firmware's ELF program headers via
> rproc_da_to_va(), and the result is used by the ELF loader
> to write firmware segments, so a malformed firmware image can
> cause writes outside the carveout.
> 
> Rewrite the bounds check entirely in u64 arithmetic. Reject
> underflow before computing offset (da < wcnss->mem_reloc).
> Replace the addition based overflow check with a
> subtraction based one (len > wcnss->mem_size - offset) so no
> intermediate sum can wrap.
> 
> Fixes: aed361adca9f ("remoteproc: qcom: Introduce WCNSS peripheral image loader")
> Cc: stable@vger.kernel.org
> Signed-off-by: Atul Akella <atul.akella@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
