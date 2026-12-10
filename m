Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916739;
	b=cprN6Q61Dl9hjvElEOEwM8UnltfJwk4LStv/mUxE5e6vMQuBQHio6n2V5Fqh/xFf7Vql
	 zeD+j2NmUXUYXBl0jA1N9AlZn4NbgBFAKA73eF3WkZb07gSoXvw/BMqcsEeocEo2copxW
	 jfHEAcA5KKYaZEQvMJ+e2ciHdtl3kPz5w51NBrGucTzni0rn9oMGgN2gALjXIoNcCD0t0
	 h7HvxKQjDBGDf0lWjhqtFJmaLti23NAK9BzA6DqC82dvhYdQl7/SAXV6Eaw45KXOFctW9
	 Xmh/YLkSIbfPrUPSkMiZBaIZEPENuhnDJyUw8pqy3uin2OsL9XrLiEm4ASrV+d66EkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916739;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xZ2OZFRNUf3IKokDXB+GXxZoulT3dCc5hOY1m+4S2ZA=;
	b=zUXyhRaRQGpZYiWbJo3RUgpXacRYDtuRUiodcudPMSSohG4Mn9Bxb6CAt/XbaYZyo4iR
	 k46jjw+tlPke1cc8JNTtr+06ynF4YahZtvV9Q+ubFpdkzqpolP1bdtFdm5OrotQlU8vlg
	 gsbYWXfCgb6czr9H7aAilcdVSRu1w/3u7c3fv8qqJq0bhPmLedQyqfip1pShGDeSFFvZB
	 wwx/IAbQ22u261U5SK8EhsdIyQe4O9EPsUIs61yVMoXjXCG1Zk8YKS1IVhclsju02aK37
	 prIRjXElOC7n3+ZZjL4Ziwx3JpzBFD0ymLzJ1wA6sQH5xEOOSYbUVM3PkFcqLMujPaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LowaEuSH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WxTSCkCh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1C14606A329
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 15:32:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1C14606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LowaEuSH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WxTSCkCh
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAIqNx2396798
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 15:32:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xZ2OZFRNUf3IKokDXB+GXxZoulT3dCc5hOY1m+4S2ZA=; b=LowaEuSHgCiz8YkA
	vQ0Terp3erWAGqAQ2S8t4EJzTy+h3/RtJNUFS+VTwbzJT2oVH7EDjiMuG2Tez+CV
	1fei0bst0mPO5cI0TzVm07oMLvmJZnoz+CkAu5zLG+EHqiw9fyJwFKDNIF6PvA10
	8mW0qVjwzUbkosJZNMdfHq736zmvRItudyltDDK1yJLjBxv7/h9nxTVFK0jn1yPb
	7JpKIjblIoNU2HlyZ/M1wngq+pgrn8KJPYz9cuELsfk4xfG+hDW4JisY0j6z7/lC
	CRKHbpHr0AZYIvkO0GYOMM+UQABxf2xn3bch4k30QKHwga8ET3GlC4ePUsjZBhQN
	CbEY7Q==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2nadum-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 15:32:18 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-864411bd91fso321635a34.3
        for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 07:32:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916737; x=1797521537; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xZ2OZFRNUf3IKokDXB+GXxZoulT3dCc5hOY1m+4S2ZA=;
        b=WxTSCkCha6OJj+mZEHnlIeydL965ITXuskcyJk0qgTOAmClIYw9J8u3tyo9cJMykfJ
         i9vdCzLrmR2stuFq3etV44oV8xaM6kYYjLdkzwoj/bMXALKb+8NXfRCyMcJR653UJzrz
         h+m3oWZwhGUhol8fSCw7THFbjoRVpoQA9x+nv52ZtBSVelM9BdYu9lBOC5sZFJDNFbZX
         i5Yjfv6rjsBJh0WmssaLsJvsjcHwyKtKT/iOIIjslzkwsqmTrN/DNbp5TMgT+Ij1OPhQ
         8gXD3a9KCjFyieaz1CqxoPclBO/vLFciS4ERXgiGC+rwyLq5lJdnG/WSzTmx7jNdbJth
         rCTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916737; x=1797521537;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xZ2OZFRNUf3IKokDXB+GXxZoulT3dCc5hOY1m+4S2ZA=;
        b=e0Adv4zuOH2E3GQwrGdK7REW0PV0TH1Lld1R/UtI8j8Jqzvxkh9f31xXK+pC/t9YRl
         67sfBjx+rWNB4Rg7xL0sYBZ7kSZoWUwob2Lh4D3NKXZ8rpbSa1gw2o4USFF64gwXJXny
         Aoa+kO//U+/vq7VKNkQiSYI514TxoInB47p1UPtB1zSIeNCOQbgJZLV6f8BCALkMOAnF
         vLz+cgG43s+uTKTExwLC9M1vjmsN6jKbVDSKrTLfzYVTWL8ryX0xldXmIH1LjjrvIIPO
         cea/RKA0eU599tiIV8HNxHqVTaQgq6lBJJQ9/4qgx7n4owxnNpTCcY1gFQf+T4pvGznr
         Swaw==
X-Forwarded-Encrypted: i=1; AL+hErEEW99ddLBPRVHnB5DTagdp1jzHgA28Hm8e5usc8bCc3o3SlYLcMdJTAMvMP6UDpYgp38xqadHaRpyRn5/hTPZ6@vger.kernel.org
X-Gm-Message-State: APuU4Z/+fncWuepW5HRyzxNMqELLVzwQjk4U+1t3ky/ygKZVtyp/spK1
	zrQb38UGGUQqnmLuE1Xm13YPmR1rnu4+wqgaAQZboiuJy3oy6O+NXVWFE6kOqDQ69FqoK//9pJJ
	NdyWi7j54ZAgWuGQp7R1BgAXoHPw1NHniGOf8+JWN+DJG7Ws5ZzRHrgr4u0nRZ6slev9zgVWp
X-Gm-Gg: AZFdTZeks3h8v57Htsp/CEpneVpfONDnVIyhtnmrzkiEaafx/AUXGhi5juiW82pdpia
	ffjQyqLj4hJfpCosTlnGc9Ev04zJXg4qiVgQqrpf5wDrTmZrk0fX3Fa8WNJ21G9vkkIoOVOInMM
	W2dloJc105IvBaONTX3f+KADaX25J5livaiyivdvIkh1RX2v5B73lXjqRhA96Vn+qDPjEcKKNs7
	8qFYK+mN9QYb28361OKwOeIGf41TZTjohsFtNGR833aBC00pFFbPT4uUjfX1/Dc47Iymztq23QQ
	ow9IpbfXNDtgj/mESlVbhECF7dkLUATzA9eHTZ5SV4NWcq9MqhQ28UyjTnKaYQzW+i7kvtKBwPC
	2v1SuS+0D4x/NhkV29nz0MTzlYVaVPI4jQZdJXyppBg07nV+iooxkChkOSL1RG31nYVCQGwo=
X-Received: by 2002:a05:6808:6711:b0:4f4:d7:b168 with SMTP id 5614622812f47-57f9e29bbb7mr6793607b6e.3.1796916736998;
        Thu, 10 Dec 2026 07:32:16 -0800 (PST)
X-Received: by 2002:a05:6808:6711:b0:4f4:d7:b168 with SMTP id 5614622812f47-57f9e29bbb7mr6793526b6e.3.1796916736267;
        Thu, 10 Dec 2026 07:32:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c7b55bsm204631666b.66.2026.12.10.07.32.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:32:15 -0800 (PST)
Message-ID: <93ac4fe2-cd66-4c68-8c2a-a836d1ded616@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:32:12 +0100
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
Subject: Re: [PATCH v3 7/7] arm64: dts: qcom: sm7125-samsung: enable
 remoteprocs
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
        linux-remoteproc@vger.kernel.org
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-7-1362e367ffa3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-7-1362e367ffa3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX8NN6wdJ3XNGQ
 zGadunY2U2fqNFn+0WUwMQH5Z/mZ+ctQt6jxYnhwx9OnxPl6SKfnMRF42Hft4naIvybCU37vUuw
 Fc9zNllUspaPqQ8y2N8PuHUri5jAKAMeZuU45TzZAwbOzQVRNCH4tEuOizKQLXw6vldMYiI9kID
 jhf6aRv8Kl4UxxNeS6k86oXqKqdgltef9qv2oJlPVxNJmszU/o/s12jn/Q9eGXUHJ0RD0j3Q1/B
 agW2suMllx++5MOf+qLjvwbv0hlcWIb4KpaFWURbjyE8W/Fb3+Te7VrJ4ZoHTdsb4fbx+cPp+za
 aVXiymHzec62kkfqMkFVTUzbvflP+btYaOzvhqgndZWPDdXxydGxVZUV+0moCBw/zwJoK/KZC/x
 XqwD3fnEkL1DumSRaCMgnKznTU4Te1MNv1Q5Uciwou7YZJYn9SRx2MsALVRCo5xs1mkYdEVVxs8
 cpcZmbuzDG93n/cFmqg==
X-Proofpoint-ORIG-GUID: Mm4hIbtNhgsyKS8bu0rySMsTL45y_Oj-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfXy3ICVfcEXTn/
 YMF/IyLHxoAl14LhEA6ZpLNfmOjtpJBFZ9atMhoI2lzGEuX7umH5WsAR6OJB0Eq6x1Exsw1uqZg
 91V+TahB88gdpFgSDZ4CoX6w2jzp2kk=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1ac602 cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pGLkceISAAAA:8 a=tjjZncoPaqEnDxSCm50A:9 a=QEXdDO2ut3YA:10
 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-GUID: Mm4hIbtNhgsyKS8bu0rySMsTL45y_Oj-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061

On 12/9/26 11:07 PM, Erikas Bitovtas wrote:
> Enable ADSP, CDSP, IPA, MPSS remoteproc and Venus video codec nodes
> for Samsung Galaxy A52 and A72, and list firmwares needed for them.
> 
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

[...]

> +&remoteproc_adsp {
> +	memory-region = <&adsp_mem>;
> +};

You don't need to rewrite this if you rewrite the node, the
phandles resolve anyway

Konrad
