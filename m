Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636667;
	b=w9mqhvcaBLkDzkWsyDRdrbRKmryC36rhh1sHqcEmyq3gM1dpcwLWOEIYwpgeEXbwFWFY
	 sK/M+xsw4HIcf0mJKsdpT+gY43BBJICr3CrRgnOUloBgT6DOpVv/u8KfSllmqi2P/B/J4
	 Tl2mxGWBJjh0uqjQH+thZ41uvpYgpZdX037LuR7qk0mG8Wm6114CLdB8RAX1uxFdmh0E7
	 F5dZCLMNcHWq7t5isALwOmDxyYgAIued7rRzrYRx0yzvEaT7IoNPBJgdRPThD5vRl8GVn
	 0dxBdie1fI+OnViOCJbl7Ht90F1oATarZifgn8P/IqvdHFNl+ms3wYC87dp8VBCpD6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636667;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8POcUgfVlejX8FeCLcGmdXV/VgrAyoah26p3jbXs6Vw=;
	b=wCctzOcX0L+ubU37EO9rHWmK77yam+v+L2ypP9QQvlAn6s/jPK5GQt/IIiXnRMtk2TA5
	 JjoQR0SuJwyx/r6kepYqQMNUSC6FUdCj6h0dKiwAJ7sUDxpBSCCoEK7l3rVXSoj7vKPW9
	 ZB1/0YKNX5DNI3FAbEVigTeYi8C2pQImqRztsj3G8/iTnriaR/P6q2VgZsBRTI9MEe7jM
	 0JIP6BxQVcdqtmopxK6rm80HNbfQfMQYRe7oYn9paVvOaytB5wc4L8xO0WrnN41NBYz5M
	 3ok3nobEPKQJvbG9olzUYTKjPMf9Iowr1IBnQOzk3YRBf79SH8sTm3UkeLTyqImBLKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jckb3NNB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a286XF8r;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB69606A324
	for <linux-remoteproc@vger.kernel.org>; Mon,  7 Dec 2026 09:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BB69606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jckb3NNB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a286XF8r
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jx4a3274850
	for <linux-remoteproc@vger.kernel.org>; Mon, 7 Dec 2026 09:44:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8POcUgfVlejX8FeCLcGmdXV/VgrAyoah26p3jbXs6Vw=; b=jckb3NNBldMEj7Io
	UU0xVKxjzH49Uv2xBBF0kNTumqcXKMQYWA1JTlfveuTaRRzqILdKV7qkqxyGKEH7
	MNhrHVkCS227xdJOdhH9vkQP/RkWioIw/Pfy0fGUJMGmsdniGz9uwB07+jOAB1OC
	WMB5+zcYkueqa90NFxq74/M9ay2RZe61/A7ZBpg0Z3DHBLKf0c9Ofgvlg1wdnKl1
	vM4W4e2a0b7JI5fWs6hqfkvybNXPQ/yRd96RbI21n4s5PSebvJZEZGbsC5cOJ4Du
	0D+lOsW+rlelM75NcNaD6+M8US+5kGZqi+ZOPlQi0C0sRSrFFIlHpP55vax6Qzkc
	Zq4VXw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4xxfd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Mon, 07 Dec 2026 09:44:25 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5360b8cf8f5so5684371cf.3
        for <linux-remoteproc@vger.kernel.org>; Mon, 07 Dec 2026 01:44:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796636665; x=1797241465; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8POcUgfVlejX8FeCLcGmdXV/VgrAyoah26p3jbXs6Vw=;
        b=a286XF8rhKIHG/M3y4Q94FWrSIIC5+D+4bFRlaZ1SQHDTKsfknUtIiaQHc5pi7bAnH
         4JnoHEWgZV0ZKi/BH7L9kD9HIKSMwHS/zUtbaeMYsD9LwyKA13b0D6JV5/fDr4jCPWpq
         f2ffdn9QLpVR+jq1FKPcwEnJJepH1NXT5xj3LDvLarsuHbc6n/LhSq2dZU+ICl09m3g2
         G5utVr9Kvm3jk/VXdIT+yiYRsB2GRh8YFgsKBOBhv9mCNTj5oVSJv8v+yZh2Eo5DELNq
         JQ9mPtn+vWC2afoCecHy2jF4gTXfsdZB/xxP6jPoYHvkeOo+FJ/MVcjYwfCi7bQMWRH9
         hu9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636665; x=1797241465;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8POcUgfVlejX8FeCLcGmdXV/VgrAyoah26p3jbXs6Vw=;
        b=gezjG9rFqPgK8mkf6Xk5SkOglD+r4rwpwkL+uV5pipoQ3xG/uuHu7uU5fmXswkoruC
         qmfS+1pMq59wwilFskhQGAnN9oQOK6loiN921LFtvXt/PruF2uFAVlgI8HlD+Az7khCD
         Kn4o30jPD5nLkbulqobei74tjSCpKKbpznlIcX/g8TAAnqnLUxY20nqCJrBgu7ze/NWG
         vkE5zlcSa14anZB2G/4Gv9rfl75K2mHkVMORcfLkLGBLpLX7wfhxpYgfb1iKrUSnBWtR
         paRKbc1q7twcrFMIQnrURDYmdUAjhO/lTNyW+TYZwh33g1zlMtSzBA22ys7klbMFiF21
         yoHA==
X-Forwarded-Encrypted: i=1; AL+hErEYMGIYJR3Iil88WH0MgaR0sZNW6twjVp+FGq/mgUy1TRgPhmoW1+USGYtF+cPBbyxW5T77SHXfYm3GXOac3DDD@vger.kernel.org
X-Gm-Message-State: APuU4Z+8dIprN1WFStT2XQa4KCGjdR4RcD26KTTw9bgvSitKXuaYFhdN
	TPRyR4EtLeoh5iJTNGGB08MS0qZFtfj1l9mEnZJ4kIm58BjeG0+AnEidBrcHwIdc6kGvONXxysA
	6MZDwwbS19AFpnoy42OG2bxjfirrG5DWdDP6DQ37RkARYbLeNraUihTb+L9g192QmDMrk7GSB
X-Gm-Gg: AZFdTZci3X3SxBterkYHbkIk8qISe91Esc2oGHcJ1McmVI3vU0RiVC4uVtAtr3ebb2X
	ep5hD7F1TBFNKt+0y+pXA8m0HxToSaIEOY28mTD+xMFt1LtxDiuDMdK34/F7B88w6FBaB51YwFc
	8/1nBSkuiMxdR2y3jsO7VBhh9dsX5g18zmcqjx9VYp7RWSt31Jf9Op+yhp8NwE1TGds95k7wKCq
	VidHIEOJC7T+W1w5Yt3iG5AloVFoeVnaXXPFqDSR0FfbzDbWzfccqXIVeSC0iMie/o7M5oWGEQn
	L1nhddayXqPR91WuD4QV24tucAvc2eiwAq4BkEmjli5kYkC5JdNpkoggyl2tVudaj2D6FZEezHO
	8t8/X1B+Avyu/nUPttrNfjHV6f1XQedl44e+OuFofkg3ZqFW3IIRPWNncqib87Nst2mr+kw==
X-Received: by 2002:a05:620a:541a:10b0:949:436e:45f1 with SMTP id af79cd13be357-94a8e14639amr1195528285a.0.1796636664562;
        Mon, 07 Dec 2026 01:44:24 -0800 (PST)
X-Received: by 2002:a05:620a:541a:10b0:949:436e:45f1 with SMTP id af79cd13be357-94a8e14639amr1195524485a.0.1796636664050;
        Mon, 07 Dec 2026 01:44:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3821basm411451866b.30.2026.12.07.01.44.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 01:44:23 -0800 (PST)
Message-ID: <eda7ad25-9679-4833-aecf-af7ebb75b04a@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:44:18 +0100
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
Subject: Re: [PATCH v4 2/3] remoteproc: qcom_q6v5_mss: Publish socinfo for
 Pixel modems
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Miro Mraz <mraz.miro@seznam.cz>
Cc: Richard Acayan <mailingradian@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261203-modemsmem-v4-0-49279fa61909@ixit.cz>
 <20261203-modemsmem-v4-2-49279fa61909@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-modemsmem-v4-2-49279fa61909@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: LYZ6Ve4u9_4kRXGiOtzTJqma3waTwSE9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfX8awbFfJ3ezHU
 etO9Fsf/aB6BxPBiFCzBTeivStZRsPEAU5yAD2oRai9onWygwVjgGoc98ztcLqyTeizmL1odpzM
 SSp+9lbO76w1kJGcqmBg/0kS2g89MwQ=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b167ff9 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=5DQ7ndiF4k4S2Tq0LCEA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: LYZ6Ve4u9_4kRXGiOtzTJqma3waTwSE9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfX/jqtjqjVj8TS
 KeyrdeBzQvioir5+7KBRdBbB0Uf1VB07/4BGwlP3XE+VkqS6xrQHLPrBv9V/VXV2O2KEzaFUOKB
 V0vTg9nnSlIKSu7NWchZCNew1H7grpHb+fbsK2pTYkRMX3uigVs7X8L1fvuR5Tzz+Z7TnhXjt/c
 CDpv/ls0C6Hst5qK8JNlqCjppxAQi3G4jopIYXhOWSxtfgorTfDJ1pWXjTfOHECVlXAKnKJbyj9
 DBJFrYqymWkEMfgqXZZq715Jb71i3ZJwUH4BFXt7OkslpgLULHnDpICrY3HxHtxk2FXEvl2ObS5
 YzwKSIwCuGCVH375xeWdQ7WpUwPBWc9Jpf3GtGay045GZJ7/KK/dICwGh5du+QMZ+iWZTYVzRgw
 kBDE6dU/AnQFrmU3XGA5U5+vDFnFH/vsvZXDqlMCEHQlPjFq8OFg8PvMd5BsGP2XILHWCLineQR
 7fPSqjlPn2OJyM1vBLg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070028

On 12/3/26 8:53 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The modem firmware on Google Pixel boards (Pixel 3 through Pixel 5a)
> reads the SoC platform type, subtype and revision from the first
> vendor-reserved SMEM item (item 134) when it boots, and refuses to
> come up unless the application processor has filled it in.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
