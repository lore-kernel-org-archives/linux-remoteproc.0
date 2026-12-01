Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116671;
	b=sBPRsqYQba0vov1VwyNFyzggDtGQA108t0+jt9czEH2CT9KL6VOARzZS9reYsATYSMGq
	 qeI27S/wiq0tWCkn7+pKUqxYqOIifUudzDzxKWqDXk4vml0EyxzikBWWAGZAwzOjwI/U1
	 BQBTfdkIOWeaJgu/q+Ct9g+nDCT3+HCX/uadP2T9cAhbiDp2vsAOPm7WcVBkINtPWsR1f
	 sPqaheJS/FntKO9S4TiZsuWC9q2JlaP90WB9FTqJjWbQx+oLU66y9y1m9lUizuJyMbRh/
	 RIO7V2+KknOwmXQ8XYZ1xtkbFjToEvJr4C4J/VnYLJce/+hfYxLQsyHxH0B4f1BHgXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116671;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ISNqVXqqtlkzq7F3oKmpI/R/bGj7IfOk9GARvTDiGJo=;
	b=z0R0tvxjlvosN/PmeSRnaeadiICl9zWn9anZ30vgQrU5u5dor4XnJCtOSwwu0TBgJkd0
	 fZo+wSdOq4WZT7vB5m2Ki0QDTS5KS3miZL7ktpL1nCdPakVYrnPhzvjMY3WTqz4Mxl7qf
	 2u6h1xSWkXknduomIFtj3shVOIWutBpILK33AFKd5mJOTMy2Mt7BJnERFNoI+7j3+4EsP
	 jyDnzfyT7kOwCznMurPB1IZN0UfYLigvFjMCdu9yLhBa2F5e0SirskPY8vN+f9kUySOJj
	 E98TNsYWVbg/o3sF+MCOpneuYbxq6XZ7c5a9AQFqk/9Pjn1IgEztfcrRzpEMsSc8enA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UDvRzk8j;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VfcQeqwv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A489D606A6B3
	for <linux-remoteproc@vger.kernel.org>; Tue,  1 Dec 2026 09:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A489D606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UDvRzk8j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VfcQeqwv
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1997Ge4156646
	for <linux-remoteproc@vger.kernel.org>; Tue, 1 Dec 2026 09:17:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ISNqVXqqtlkzq7F3oKmpI/R/bGj7IfOk9GARvTDiGJo=; b=UDvRzk8jVSpE42Qv
	K45rtVC+EI9WplFkiRe30h6WvyqvLqZWKbBlMM6z42L9FX7Wc+MFdL97/r3FyBY5
	kCiDHTtvtv7ks0WcIkAKJ9X5XXvEPVffxvmcy/3c9VhwCMDXySxpa3Ma2dHj3dXI
	d7pjUO9np649gk6E2E961E3I/hw+8QSTvxWZpDOetHTzPOOidS6mOhKM60vZJT6R
	w3P8uZePkJPAVx6TmImH7q8kmI4K6VtTci/NTpE3+J8/I2EVtRR+xrWpj3LdlIac
	+H6WHDmc9Z5W6H1PmV0KBpyHq5miBCNNHedfg0z5qW8YVB9cKLrkuB1znqW0tNEF
	swrlVA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts17eu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Tue, 01 Dec 2026 09:17:49 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-945e8a244bfso119315585a.3
        for <linux-remoteproc@vger.kernel.org>; Tue, 01 Dec 2026 01:17:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796116669; x=1796721469; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ISNqVXqqtlkzq7F3oKmpI/R/bGj7IfOk9GARvTDiGJo=;
        b=VfcQeqwv4jsZyBIDWyOEL3LqAElQHBBomhWhK7hMU0UpyHn/H1tKIh3vhuhn7ZbduN
         aklVrjUvJkAFcSay0l0/0ita4Qhx5+vOLRJB4ufaqt0FIn7KfKvlIAsTTw2z7qtwCXDG
         tPBu2DvKnsM6ryCLUvgC5Rh9QwptNirM6lJYAzUO4c1dTfx4JV4uckZOCzXkxIvm9P6I
         HKdyGSu+sSDVI3Djuyo1tPVrGriQXWRm/lUFtSKlEnzwnRXE4areEPVwlzdTzSjnMrKU
         ZHpEJOobk1EZCs7S4H60VH2KWIcbFe+yHYLN/bJtUUChQx7VGy73XuJIobENB0+xccxN
         KnVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116669; x=1796721469;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ISNqVXqqtlkzq7F3oKmpI/R/bGj7IfOk9GARvTDiGJo=;
        b=e/fVVSHw0Jlgza083GHls2/noOz1m1dLsQJ7YKHg8pBswvzF/qVPq27cOR2OrAFzFF
         33DAQ2HBrvzJzCAN+Wzev9xJyfb86kaaOQIkss4KMBpRqRdoglTifdqlkr40KVjoM82f
         G+01YM+JazxTJ00s4qmUFH0FxnypYMKLV0jFbd7V/Ka4qQTtvYilSE7/EVq+xAUueq07
         2mybY8GsDMSc0/eWFmh0e/aCAVv/JuS2P361Qnzlw8Sv01mCvzD1MDd1ErghjagrmeIQ
         p1k3jVqCPEoLwdFWMnn1HnwxT0zP2k6N1M7LXAXX8c+ZkDSt3xriK8e3TdWkrRWBR+Fs
         /X5w==
X-Forwarded-Encrypted: i=1; AL+hErGZI47nlR0admBTuQhEdFPR5eMtCLNYjedQhplC2IdObuGe2R3k4ANfvc6NsiOlBHgv05HleCm7xFemLc/hV7Ls@vger.kernel.org
X-Gm-Message-State: APuU4Z80Jpog357ySD/RcPo2rtZED2qUmtozMy2t+EPCTmtojvuxC2p1
	jAERWtME7vqB20VQMYzpz0fJMNy1nCaKIhGQyms92K5wtkDv/E5zOvJnXcshMJATAI0ZYtiDPVz
	mMtrUkBSMdwOFpSCVTxhOCkeWnYKzEONhMdYv/2AXmnI0ja4m610IsotOf5lfeYr1/OOYQc8W8t
	D84Q9U
X-Gm-Gg: AZFdTZeYNJ8WozjzVnxop/9zM/xWCyiHJQp1GpFTOmkeHGY/o12V9zbxaGeCCcNJM5G
	77PUIjLigW/iR7wAeCx7S9BndX9kt3ugKRgmv/79ViU+NghdW2S9hq9ydnj1UBF1dUfY5Xk2F09
	MYXb64OZIgiAJ+wyqSXiY1+vWL6psbmaVBH2a6yIhNnJe9/iBMr6TXFcfia7cNmG0ur6rmMw5hL
	k01+2zugiVmiU1tSXixm6jWwYXq8ib+wn4qKq/0ZAHcoFCwuDXZGBJqVCzwRgX0iOn+CJyIlX2M
	JPzDHEubyFJrfghrRgCXtlXBhPqO7LBZbaKPs9Dm8YQHi0u8Hd0tYjU0lRpKhqnz9o4qSWEZnmj
	0qi2LbeFmZk3n/kxFy5GRyZoWPBzoHtgmmrj0AqPXmvM+0ZCSJiiE/uY4mYHlMhtF6U3xDw==
X-Received: by 2002:a05:620a:5408:20b0:949:ae35:480 with SMTP id af79cd13be357-949bab50fdbmr6429597085a.6.1796116668701;
        Tue, 01 Dec 2026 01:17:48 -0800 (PST)
X-Received: by 2002:a05:620a:5408:20b0:949:ae35:480 with SMTP id af79cd13be357-949bab50fdbmr6429593285a.6.1796116668163;
        Tue, 01 Dec 2026 01:17:48 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm257347766b.32.2026.12.01.01.17.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 01:17:47 -0800 (PST)
Message-ID: <103dd8fa-5353-4ec0-82ec-8b63e2dae2d7@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:17:45 +0100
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
Subject: Re: [PATCH] remoteproc: qcom_q6v5_mss: Return an error when mapping
 an MPSS segment fails
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        andersson@kernel.org, mathieu.poirier@linaro.org,
        dmitry.baryshkov@oss.qualcomm.com
Cc: srini@kernel.org, sibi.sankar@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org
References: <20261201060041.1519883-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201060041.1519883-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfX9H4z6u8zTruF
 LLCt93YgAeNmq6V1wW2CaqupAf3/nQoY9FceWjaag/io7K9oUN4UZ/rmJ0C1qGGHEPg/3ThwFI/
 oBvhuR8Xj04xBDb9OQ8iIUJmIU/eIxp9bi1To3auvpYLqp6LPDizAEKdD88V+L2PNZJk8vfEyeq
 6qZEyodC2hFptzgiremOKmk8wg0lqOyB77AfS5wxxBnjC1IqkCk7fVdwPTQcudCXB6NvsDOxMYr
 P7HcmywvTsXHPGf8zlyTotj9J7ULgQ5nROxVyMA/LY66S1vUyyoaXvzAOe2DHtd9/HwxePE0yeU
 I9KNC7xYoxQmHVC149SZcuVJCCTgUEbuslYoBra5+Sh0GeDKlzNT0Fmmp7vZxSY03rRJnGClwbZ
 pr6/XX28wOH0QaO+rw3uMdEpEgOl0sLVOUYtNAN7W4n8t4vNhp7XEsY1FtIBqHZ7kfy7m4uFtnt
 Gj9BEDlm2CyU04gHx3Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfX156Ug0ulskhs
 mXVTFpnu25S9A1HQLec9TFGzqtlRUjS7paDbG571VFp/BaanE8bU0jslr2+1lyI1yyPCXgmC0CR
 fjexZqV2UzZb3zbD7BiyrHCKIfyPNL8=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0e90bd cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=PQhxgeTYNpIBcaraJUMA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: v5ZKN6q7d2JIQaS61M6GHrBod0bZnKrQ
X-Proofpoint-GUID: v5ZKN6q7d2JIQaS61M6GHrBod0bZnKrQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010036

On 12/1/26 7:00 AM, Gopikrishna Garmidi wrote:
> If memremap() fails in q6v5_mpss_load(), the error path jumps to
> release_firmware without setting ret. At that point ret still holds 0
> from the earlier memory ownership transfer, or a non-negative status
> read back from the previous segment, and the function returns
> "ret < 0 ? ret : 0", which is 0.
> 
> The caller then treats the load as successful and waits for the modem to
> start, which can't happen because the image was never authenticated, and
> fails only after the start timeout.
> 
> Return -ENOMEM so the failure is reported right away.
> 
> Fixes: 051fb70fd4ea ("remoteproc: qcom: Driver for the self-authenticating Hexagon v5")
> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
