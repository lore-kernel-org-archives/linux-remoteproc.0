Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305381;
	b=W7rt5Qs9iFMur+F8qqIZpwjZ18NmmWRZF7Q0tZitn3aIH5eLQPSJYFc4h8x75PNWQCiB
	 9QZfVBSZGJTvZR6VokKk8f54YQWDgLj7rhabPIzf95RNLDb0S/BmB5ZYvpkMZ1Zr5E1iQ
	 mFx51u4qnXA3MrmM+aelcYsj7I7Gk5ezjVaVFNLlMcpXb9AYdGIUzHD6eh2HlwFzA1tO8
	 ihvBgt5+5zFIU4uFHJzT2xJPyMBDesyskTarG05NOW5+QA60XLX3Gf5WtJlfnzGVoBblW
	 DS9pOuQewnW9JWFkwJoSQV+pwHqLoyGiRrwHdYc4Azs0sS6C/FjJwtcApPRSQZirEcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305381;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+SpzgnLroyvM5948aqKxAlpsc7XmubmEAh66fT/JG6M=;
	b=MqHsFkTymOgShcF6e/st422Qv/uhRFgayKe9DX9OOdmttpEpoLJmDmCVmEHNPrMYIzwK
	 jlbtLUrTHoskMA+/ajobdqj32/h2ESZ3r5i2P/Uk3em13sSNT+12O/KTkKooeiy+g3pRv
	 Nav0Fd/qthim/rfjcr5vMUIDC8bSGpRo7U//YIgRFr3oYU3yRE34karXyRqLhiiqUUR7C
	 JwNN463g343Iwyj901HmdgB4dsQpwdgqrl3v5jNCQsnfNjckoVTIqMPL3eGS3WrqoBiqu
	 tFdtn7KqXQBsJZRrmrhWXWIEa4ZqDGJUyeE453gXGWo7UKP4+r0T8UO153HMCyBmDwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TqzAghfv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ql9tDhu6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 742A9606A681
	for <linux-remoteproc@vger.kernel.org>; Thu,  3 Dec 2026 13:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 742A9606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TqzAghfv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ql9tDhu6
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGEop4014759
	for <linux-remoteproc@vger.kernel.org>; Thu, 3 Dec 2026 13:42:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+SpzgnLroyvM5948aqKxAlpsc7XmubmEAh66fT/JG6M=; b=TqzAghfvNjJOVADr
	/CECP7ReiIetzhN18Mwa0Gtf2OBH8oMFHQTqvmEIsQu8cP6VaqCCD8Q8Ws0x4YUv
	QbXersA0yMMSD5YFgSRlSRxb5VMC8l/UofpwxOHe6kA8RojYQQhbmKlXs0qvX0eb
	WHaxS+1R7YRO4nEi4wyUgBeWbIBDPMrgqlqlS2qx3cwbeq2axbwHM9AmKIhTAtAe
	JglIXEM2mHdhrKSDKMKo/h54oWDbtPpfLzwrG3QNCxmdBxD4yakDhGpKfmVUATaN
	36pE8dY0a1dFChI6I3mczORyshCWTIDTFg5+xEijC4//ThN9acNbYib0b0j5jEiQ
	rUruKA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c99gv8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Thu, 03 Dec 2026 13:42:59 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-945e8a244bfso167994285a.3
        for <linux-remoteproc@vger.kernel.org>; Thu, 03 Dec 2026 05:42:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796305378; x=1796910178; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+SpzgnLroyvM5948aqKxAlpsc7XmubmEAh66fT/JG6M=;
        b=Ql9tDhu6mWtql/UnFMMcFZfEy3a6IBxPaE4Z1m8Qi0NtWWss/c2JNN/PeFoK6NbhHP
         C6TO+I3nWGYncnxjwiUI3R+DTomj3FN05oH+blYjD3xCWyLpNVvHlkXf7KmdzIwCtuI0
         klViyUgYvp6hf4F0Ns3SViUR/MgsqChCWFkMWpnTDgcqoc5AbQvVqFiZeYgtX7juWvJz
         +gtjaC5hY6NVSv643hE2D/ro3b/gm2CZPQqwZex/4PY8SKzYOidi8XewHPc0vBDfmits
         lNy/xG0vVAWb29wYAWeiroglP+3DplQHQdZq6McEYThSMHM3r3vR3nd+23Z2Nbfx+QUp
         RAiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305378; x=1796910178;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+SpzgnLroyvM5948aqKxAlpsc7XmubmEAh66fT/JG6M=;
        b=X82XSfHA1xk4ulyrfetnatFyQyfre7eyPD9jqt2ftwlPP9RmTZnb3tuPffIyRtoxFK
         YRpyCrBsK9GCQjV7oigIOiBcER3QLo7Jt0CAyjwd41pCSKAknRrsn9r3MIQqcmEU5qMp
         lh1VyTCUyJTM4BgnzkTMF23kvCgDWhcRYU8noKuTCvI2D3I3rYDT30WPpiN+h+NGLv3t
         QCw6DuBXBh5jSbB9d1+DFUmoniKKtqUxsNTZia8SDXthRHE1Z6C1zY8imRDtFMMaolea
         tcdL6uW6R7SyaqslhDf0W4ftbG0CuCYfYak9lK9mWtDSmPlbJm+5u+nXDmVb/nmAZQN6
         +uRg==
X-Forwarded-Encrypted: i=1; AL+hErHbhUB9XgfloWbZdAOuKfeOWBed+bX3rNEHi2UBKrM/qDjSGy/jFbcKmECC0bhcv1IbQ+qBXUX01LFysG/5JglV@vger.kernel.org
X-Gm-Message-State: APuU4Z9vIOgbR3b7PEpH2zws0uxA45Q/vZch3ayH7SQC85VeLJ7+IvBJ
	wEq3qdgSOqW34SWaX+6ifHOIfptN4BLPHJZHV9+uGhgAET0S6CIiFxmmeRAVOnj/avV5OXOFbVj
	ANaESN/7+b1EESqbN/9TlAnkZtOnKxPo1nxUYwHzNOVwIAM3ufLovv3OU6X6qC6ZQ2Me6mWk2
X-Gm-Gg: AZFdTZcZYJwf+A978aQswBNdxgONQHHApxIjc+3mjQNJ7PVMEAmZ/Y8717kOT5g/L8Q
	fmktRHiXgvqDhElxSp/BPxgVGpecsshjOXhm4d9ghD7JJA8YYFIr/2iTi2845yZnlk3gSlqi4Vb
	Nc7IZPmMMNeSnDmBTz2ceI0/eLugr/hgjYMe6+YlazpPUv4SxEkrYnSVMFCd8jOzW61YuZScWEj
	7vFB9SIUih9//o5vVp6DF2Gp9jNF6n4L6wbQWIi92faq+f2ed+/bEk40psmkhidrl7ZTdpP2zmN
	N1LPnq17kmDb9c4kRLAPw6CHG6uxQlUK82/5okySCrJqT7WwbnKnxqK1d419RgCY/sYlTEoZKMd
	ONMp3UTBLdMQajSERRRTCKylp2mvK2X9XlifPLq4MzrCVl5lT290/ZFz5amOMqfktbMjFoQ==
X-Received: by 2002:a05:620a:2e2:b0:944:12fe:c8f1 with SMTP id af79cd13be357-94a741bec8cmr269611985a.0.1796305378610;
        Thu, 03 Dec 2026 05:42:58 -0800 (PST)
X-Received: by 2002:a05:620a:2e2:b0:944:12fe:c8f1 with SMTP id af79cd13be357-94a741bec8cmr269606685a.0.1796305378087;
        Thu, 03 Dec 2026 05:42:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba3710721bsm18003777a12.29.2026.12.03.05.42.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:42:57 -0800 (PST)
Message-ID: <e04bcedf-a41e-49b3-b529-0fd2cd3c02c3@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:42:54 +0100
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
Subject: Re: [PATCH 2/2] remoteproc: qcom: Add sdm660 cdsp resource descriptor
To: Nickolay Goppen <setotau@mainlining.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261114-qcom-sdm660-rproc-pmdomain-v1-0-980f956e5154@mainlining.org>
 <20261114-qcom-sdm660-rproc-pmdomain-v1-2-980f956e5154@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261114-qcom-sdm660-rproc-pmdomain-v1-2-980f956e5154@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b1171e3 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=OuZLqq7tAAAA:8 a=EUspDBNiAAAA:8 a=ObfWOrbxz4qQoeE2vsQA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-ORIG-GUID: S1ycqbF_kQr8IHGTF2qo5h0i7Plvu7IF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX/0Y6QAC4yL9v
 wFFSMhwaW1WndWREknEspSgmeGpQ1CBRP8zD8GRXG4S6CF7D1kWKMk+qhZUHVAyGB2qLQt1nIDm
 YYJyz12ntJdnDAt2ANbSd1kI7CMfEjGI+FjposXcH8fCN4aHjtEkzUUnYYcCgZOPuPjGaKOR1lz
 cgNfSuvSkYjzTDCky6Yvx6Im4e+jETlFUBD69Ceh0cZGgfs7ywdQlppwZOHj1fJZAmg4SzTR5Ql
 uE9lbXpuGqov1aYPOGG9SfQqSCLUxVP0vtmMf10cDnbjX9a59rrU51VUnvXnShB3Dg1h2LBNpKf
 tiLLRqs4hLSH3rUc0eYnPQZhCoYWhfpFlTPVx19lPa9EplvRc9miab7S6ktywK91up5+9Wj+OOq
 CQmyHlSyfHhvjIGWY+02Xp8YnnQoV5w1Oe1kmpv21TFVACMvKWDcituX28lHVTwNu9R59Jq6yjL
 CHLsjGnqW/chZ/TPtdg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfXwlShs1HhOuNb
 SX3qao7RHazJPKR6MVzdTz4xr/4EWZyAnQ9UVAOoikXOIeyY4a2RmbbkyULEd4PRUCHLwNX+v+G
 XzQxBQJNvR3CNWGR/f/N2ObSLZ4Ibp0=
X-Proofpoint-GUID: S1ycqbF_kQr8IHGTF2qo5h0i7Plvu7IF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030054

On 11/14/26 8:23 PM, Nickolay Goppen wrote:
> Add an sdm660-specific cdsp resource descriptor to support cx power
> domain for sdm660 cdsp
> 
> Fixes: 950c74fd6cd80ae6773aa3bf4cb4321b83f194d2 ("remoteproc: qcom: pas: Add support for SDM660 CDSP")
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
