Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588419;
	b=24w2VhXHrcCDLj7kFtWl+irJbGU4iuDYqyT49c4pRUQjjpPh6z3hGVCmO+z6hj55exuO
	 1lrmzhQ+yuftcc/k6bAR7tGp0G2VF0/EcUpCq8MBlj/CnLIJx2+xy1ehVu5D7YssfyqVO
	 ud9/lrlrC5X8+1F6ShtF0dFr4JKEMmvXATIz3QcsmHehYG1pbZwjy4nt657VGAb9naSS1
	 sd7rDwDhEIZTjfd2GoxITEUEzNViHQn80nnreeEoyIN7ZJ/Y6GuHhI8u28jlqe7G9Q7ZY
	 no3J+xxUoMuJqXG95SjCnrmCzUhmGpjsJqW0CUVo6axcwNTRQzRyWc22/vGCFQ3wg0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588419;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VCAN4TSp5XUeyFKMxID3f/jftKArYyQVWUENnXbpNsg=;
	b=nZXiPGNnNqyhp+1uro7s/tJ/iac4aykhs3IBBV+XaJ2bK3T+g7wypz9jnr8+SH+9ArvD
	 w3fqcb2UTHONkkFetaHX2bR0OL6fkvmu4hC5uDrDh6H1ndT4539OmG4nOlmu3fg72RI++
	 aBMi8/JptK5NLcE8BluZ7u+PGCv5w+W0PZHyyZgnaVKBXqgpeMYdoDfhbF1x55L5lI8kv
	 02TQ7AW9ihcniozrwe61aPBnaxJtr/1jyUadTp7OTHWQiSIM0Rj2S1MAMF+IC2YtP34jm
	 ohlJ56rVaCRhqWUhE6k5B7dETe05NghYIzRjdnXNQRLLmzL2eklNzpLRRiQxP2B/Paw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RYUd1aKi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FMlr31dX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7329D606A32D
	for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 10:06:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7329D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RYUd1aKi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FMlr31dX
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q7ed479557
	for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 10:06:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VCAN4TSp5XUeyFKMxID3f/jftKArYyQVWUENnXbpNsg=; b=RYUd1aKiJrQjgBsh
	7c9ppEklY8mIEvdD2bZn2OL2QibfosfnfO9gVFZpVvaMm+fLfKi/J4SPQ901zoNp
	deiQjBlQdRqUxXAh7WsfX82rMAemqU/CUsxIPve1MeZYhKl1IphPwXqYxNkxYnkx
	hrGCMgGZ8mvUZZDIKUxg70BAYfLHNhiZe5tOewARqikIBNSxn868wcS/xw/bBZoF
	/vfYWOOr2ZgOa7LSJ7V+LIXn/UUquaO4V91YeX17+OjdXQZEgAPd8id4FXCmb5Dn
	L5+N/8wjl13YtYmmAKQ+pNpNSl74l4svd8LLGN4u/U5NoA4By65zZ1vYmhEbsB4D
	WPnbDQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hb4d2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 10:06:58 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94f7c41163fso19082185a.0
        for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 02:06:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588418; x=1798193218; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VCAN4TSp5XUeyFKMxID3f/jftKArYyQVWUENnXbpNsg=;
        b=FMlr31dXOlZLfkuIWqCOHVI9wQkMjMF6Kn8k8GoLLhzEraZ5qbIm3hg/DPAoYecn1F
         3ehGS0ZjgZQajgRz31LsPFvsqAKvQsp1N+M9s0X7K93BwbD9L1X/GiYDF03jAvRdsgtW
         sAwWK+8UlUmC/EphCoBTfPSUkq2HjZjvY2LqX5ZPXbRf5bHkfRZgzsuiMA4OvpWjLPEF
         0GeBL9MIrSuKo2zUbXUBchJhp59MRRctR91/ct4d1X7K48fBeLq6EwSSDUtjpnPR/cXd
         K0pOxgcCIo06RnEJc8PqEhFcQvJXg0auc9vwPurluvHdpI+w2Lf23gszJfIZceZ+822P
         UStA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588418; x=1798193218;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VCAN4TSp5XUeyFKMxID3f/jftKArYyQVWUENnXbpNsg=;
        b=rPHajfLD+Le7gWlsUdZkoenX4gTUEn898ffZaHPwbWcTnkebfmd8J1yWYJTWJU9Iqq
         LhfT7B54Ob/WK6AmBbrVmoa9vmNFnfO/pMC7WkyD1oTxsdu4dxcDvl/EgmVgV4929NXn
         9jhrTwNhH+7XLSSq9trcV84cQvicCMmhh16F+B6TAIBd1VZYU5ZGCTpW+VCvyo8GP3Lw
         Cwbv7vvtJKDoWDWHbYdY67sz9/2xKL06RARam5o4VvZg2gt8cmiQq2tyibdEDkT4ShJo
         Kveq/k6D3mVKJs9dN33WyvJaDJlIOnikTB3RoWuamX+c6V0FPnqgMAyoQu/cM4TTpIGA
         4C/Q==
X-Forwarded-Encrypted: i=1; AL+hErEIGIlzp0Hc5yTvwtru33oVgK/J5BCFHVTIfpNxwcVR3afJeoORxroQE/QYr9Uvw4xURAn2gTzD556Fm5bmuDLQ@vger.kernel.org
X-Gm-Message-State: AB4q+uFWDtemsICAu3TPSDzXJADidyc27tP/emlKCq4HSM2E/8e/fjif
	UUq5DEyLFWD3eO96Md1FrJtwasPCByRXKxirA4lfce8yW/Ds+2cNWSow8UttmWyGbwjUVDFf8aR
	rtsRUsrdSqbRVMZ3OW0GJUphlgV/xUnz/CLGZMaT+XSV9nLOtD/WpqxgUFsiU3/r69EufcFX6
X-Gm-Gg: AZFdTZfqSKsoDt6bh2aXtorcm4R4UhQi8SlHq6gjQij839/GpwlVBH5ruqyob2XU3+P
	h/LLxQjGP2HFQ30mzKjQK0Fpi7yQCzae4laNIfkz0J1/D/B11aj8TQ5BwM4e5hKbqbn9wpVC19A
	mQZsDS3dn0f3WflWSQBpIoSSb4+Yq3K5YF3WpQ5pTYdvxTUL2n217WnYGNA4Fk4/UvYQ08h3gYr
	pJ1t/exvPlsBMRKFGVhNLf1EvZF3eXoLybOSF+n4/FeKggIfj5xL3TFkoPa8oBXI5FNYvcolUzf
	Bn10s/0eMM4s99T+8mV9lr3K9pm9iM7wGb4hCE6u5K1HW0J7fjaDGMwshqIs5xzj8c2Y7+grgPz
	Z/4fXFjewhUKpdpdhKvex/JxoYQn5533wMtwg2BuG7yQc8MfxVr2OEXrlTKxo+hY0ZYDsa2Yq2b
	iUhLZrGA==
X-Received: by 2002:a05:620a:8e89:b0:94b:65:7b8 with SMTP id af79cd13be357-94f129af5b1mr758047885a.3.1797588417858;
        Fri, 18 Dec 2026 02:06:57 -0800 (PST)
X-Received: by 2002:a05:620a:8e89:b0:94b:65:7b8 with SMTP id af79cd13be357-94f129af5b1mr758045085a.3.1797588417401;
        Fri, 18 Dec 2026 02:06:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8063e01b8sm3880194a12.29.2026.12.18.02.06.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:06:56 -0800 (PST)
Message-ID: <f9d32bf5-e349-47e6-bb6c-8c3149d67de6@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:06:52 +0100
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
Subject: Re: [PATCH v2 2/5] arm64: dts: qcom: sdm845: Describe the SLPI
 fastrpc compute banks
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-2-f1c3ef227739@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-sdm845-slpi-v2-2-f1c3ef227739@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXxibKK+EBdAMx
 FYYSsx3QvpIBzRyPb3cFI3zIxCn8Bi0EQSh3iS7U/N//8S79SRFW5LiGU9G/6xxZ3UmIA880jsE
 fV9bUiOE1dySwjrIvfC2ywGaYhiZUYF40QbXhFZPkLZEOM2muWduTdOe7hZiuws/RZaPbnRTcGu
 w2E5ME/zBpxMO21VNpk9729zyueaiT3YR0MIH+zfZLeu08B9ApjwoioTYqRjdTn6mDAUbG94t3s
 r+/NDsj+5kNm9SpJc+o5tMqai+N1THqUCHo1QxiOsKkWUdSZut0NSB+XqtRjOwwkuyuowvxlaBX
 o6DsH4YKrBszJIGqkM1WU1Bcr7UtqYWq0l3YOkf91PqSujmoYkFlmzztNpL2xDj9qVzOVIvmT3Z
 DJK8YPF/KESREEAONJ5yCDJh/s6dfaS9xQSVsQaj4Ii16NZrTwT0jYikIE6U1Hy/KL7+E5+JTQ1
 RdV5SJuqTBFuYMwiGUA==
X-Proofpoint-ORIG-GUID: sXMivn-2DTMnjvnFvIH12bK41jvgvN1o
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b2505c2 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=iBGRMNwyvt7ilxkz2F0A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXzYEQLEugDbIH
 w6LlRQY1s/4P37Bg+mLZmuNmVVyWOUA4gMzUqffR2XPzpuy0fwHEZjPDaMvhmT99fZFwMzRvhJC
 KVcep3ctVx2gFGJXIpJKPG86NPZE9og=
X-Proofpoint-GUID: sXMivn-2DTMnjvnFvIH12bK41jvgvN1o
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180040

On 12/17/26 8:45 PM, Dmitry Baryshkov wrote:
> The SLPI fastrpc node has a single compute bank with session ID 0 and
> no iommus, so its sessions go out on the SLPI's default stream 0x7a0.
> That stream is owned by the hypervisor and only reaches memory assigned
> to SSC_Q6: any buffer outside the fastrpc reserved pool is a fatal SMMU
> fault that resets the SoC.
> 
> The SLPI has compute banks on streams 0x7a1-0x7a3, selected by session
> IDs 1-3, the same layout as later SoCs. Describe them instead.
> 
> The fastrpc driver uses the reserved pool only for session 0, so drop
> it together with the VMIDs it was shared with, instead of handing 16 MiB
> to the remote VMs for nothing.
> 
> This depends on the SMMU driver offsetting the SLPI stream IOVAs.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
