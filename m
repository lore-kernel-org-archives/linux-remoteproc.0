Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916817;
	b=vGcHtT//E7eXpLblWHs0kVntEUQbYrPM4acWYvQS2BVsT48TfK6tkTZzxPnGpnlP0L02
	 yjqj44nj6g8IrmsNTmasiqpyLKzWhNRD2L4IA5ZZvM1cPPHPbJBUgS/Cos96fYW2LWFZU
	 BUNmyn/z4O8gisMI9/6A6M9+afzaZQX88G9GCadmCV8EHVbF6yHTQ0X+qevGatSCo2BSX
	 qOQu+ofiyrp8+Lvb3Xgf9LWXCqNvrPk+U1X1qJZWNgvkN37Hbdhf7b6yYtCqzdX5CgMmJ
	 Tk0HG0c8s3CA4jvRVU4rKa8QACMuQnLyKx+JwUKtEJycXqj+Hg2EgQBHEbByIG+LybA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916817;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=reBZHxhqgd0+Je0EdDaozF8oPLwlgJAo6u02XvyJ5Qc=;
	b=FnXalFzucWofTVhzIWFgWEhr80S+hsZdBJmqrD+8bbPtZg4J0CYV3hTY0VY3xpGqpPUF
	 Wd07DzBV6TtK8GjhcBbtMkl1fQ2DVdWX88YfLstafgxhPITxEx176kGn8eeyhc616aYng
	 EMj/6QrnHCwfLvIe5W178GjacUluU/iCQm3Xt3d81jU8ZLO+Gx6Jrc+B2VBEyd5H0N+Sb
	 1p9L7H2eSjIaRzHwbH2YJzdHtDPKbbCyRrADlwQ6cJliRrsurAInlKrpmQ5EoDohmI7RI
	 3rpauSsc8chH/5zeJTtSFFOOsTQdSeOwcP+3XcGBwSj/qnB83O7E22D3MFJs27NwopQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gwoFhePS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NImr5r4C;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FB1F606A33A
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 15:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FB1F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gwoFhePS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NImr5r4C
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAD5GLC3749867
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 15:33:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	reBZHxhqgd0+Je0EdDaozF8oPLwlgJAo6u02XvyJ5Qc=; b=gwoFhePS/dMIZP+9
	vPYmmcjxbgcZr3oFCsGur3BWrMy+OHdM7pdqpSAEWuSXagXJPzU19wCpz7FgRfkO
	Fg9lYgWNt9mmbA+xTXbkyoOqmCRcSrE9wQzs7yo2vdpzGAuGxOvqh4ulccow6f7N
	xrl/Ftfq7e23iG9ywgJxDGo3/2cqVww5oO/+MZxLlUpWCyPgEzW81FdfSN8DJMkS
	TJ6weLPlNLAXZU09Fp4gz2johSo7Ppx4ji4wYbTTB+nMUm6T1+R39QO50rLEKXGr
	23yNU9Z0IFtuXbsbJgr70HWr5dBipxStMG0lmM7LCzpp/rJe/iUE2Ze8yDlovSC2
	gwN+aA==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnphvnr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 15:33:36 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f04bdf4122so43391e0c.2
        for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 07:33:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916816; x=1797521616; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=reBZHxhqgd0+Je0EdDaozF8oPLwlgJAo6u02XvyJ5Qc=;
        b=NImr5r4CagyQF9OTKNVT8REUVgkNjWLbhRe3F0NxWSDUFAXDx8TcafnsuhrKRxNUBt
         avk0dDjF6RYDm8i2GDoysKqbOMN4dUK7H95vL6wPH5E7nJg7k0DkFPAWL7+qPMlPDxY/
         7Y8EiDeDjWfLhWwod13f3VMj1nCPoofecRvtjTQsfl6OQ6SfEuDbXAELi2Q5eKEh16hQ
         u8rSGHY11b9HZkXa4QdbUjehHvsJxQDyEqGJfzRRsKtK+uQEXCN+44Xoo48PawHNaRPF
         zJMDzLN+wdgDMl5e5mYvbwBdbbVHsiycujYEo5Lq2d3+mIi8Zf2w4MOHEC56LW3ci4Ls
         RHCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916816; x=1797521616;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=reBZHxhqgd0+Je0EdDaozF8oPLwlgJAo6u02XvyJ5Qc=;
        b=Uwmk9tQDUD8Tgjf/3b01jkCoEXAx654pt+SKzjte7DC1uynj5UTzhjt0eHn45w3ShQ
         JwifYBr4z4otDioWUTIhpWKlPMMl0BA4efeTY/V52citZN1C09ordnBvxUlm+hJxZhli
         Lc3bUAs1OIfU+ETJhznB1vFDhFAQh9R4xbwH/ZFkDfBXFLTKBQjiCdIxO7MPMfSmNTBs
         lqJXKsklhQopYNQiCkpuyfEaz+pLLHQMnfU7/Wmkh4l+qBsBLBJs0lh7SmPMbOMjPKG+
         tSZCIVrBoT1Iksk7MXfUwh8KH5sSJf+0eO2rcW0CMAlF+LeOIJhzuOkE0nyfz0NuuG3e
         ewvQ==
X-Forwarded-Encrypted: i=1; AL+hErHRTk9bG6QZ+FPBAOs34Eotx2wPEKo0ViHo4SOB1qYVnDMD9wP/zrYsAbA6fdCuk4oYFMJmh1PyZrd6g26CCK3T@vger.kernel.org
X-Gm-Message-State: AB4q+uFKu0Uq0LZVqitL95/T2ucrN3SeRBkxLMYt5+WN2aMn+230zFNu
	sTdydesxIbsR0XJQzucPsP8DcppGUbe0BkiqZAoZIXxI5qo8tysyxcoAuXUyyv+/HLA6jJKbBbQ
	sIgOqLQi+INOPEQRi8nCOH8R2gI9M7Zl5MZKpRa+B2GKCa0SMZbft4pxby0xWu//5fz10CzBn
X-Gm-Gg: AZFdTZd/MwID6ixFWw7H4i7KDgjdJTD4toH5KzQKO35Kwhcdcg1umh7iwo7MNcInRrt
	T8nHCFwAjcBduByvGmkIwvhhbv2MdZcoUo2FNPnRgdQfu8SNJidvj3HNtBRbVpsRY8YdT5gWLgR
	sfMeMbV+k9DBi4px+7uhF2Tp8dReDNLv1up/8AWG+lKMzMQSCNAEEjKnViwM4Gdk+yiOCULXsgz
	Y8Yx5YD6epM2czYp8QsB3sgdkmki3NJrm/eY7nWKiS3K9CMCm+Fmv51B2J6TX0/k77ObZKNNQRw
	Y2OKUltq22TZd1cDr3CQHNWvF8ICrSx9BxmeCF5ILXaNRJdw3vvB8DdKGuOM9mH06H6Nln+h8N7
	7Mt1oyq3ht22fx9JnyGrzpTESttE0yucAlbxW3+F2kbgVy/WDqZyiE7xzgffTuKySOKxiIgE=
X-Received: by 2002:a05:6122:4a51:10b0:5f0:4d5a:2e67 with SMTP id 71dfb90a1353d-5f0566b1bb4mr3175838e0c.5.1796916815662;
        Thu, 10 Dec 2026 07:33:35 -0800 (PST)
X-Received: by 2002:a05:6122:4a51:10b0:5f0:4d5a:2e67 with SMTP id 71dfb90a1353d-5f0566b1bb4mr3175781e0c.5.1796916815078;
        Thu, 10 Dec 2026 07:33:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c11437sm201182066b.53.2026.12.10.07.33.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:33:34 -0800 (PST)
Message-ID: <0ab6d8fd-4282-4224-bed2-2b63e3f974ad@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:33:30 +0100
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
Subject: Re: [PATCH v3 4/7] soc: qcom: pd-mapper: Add SM7125 support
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
        linux-remoteproc@vger.kernel.org, Vitalii Skorkin <nikroksm@mail.ru>,
        Vitalii Skorkin <nikroks@mainlining.org>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-4-1362e367ffa3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-4-1362e367ffa3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX7vZRheXtH7NH
 yPn5NUqk7ec8j4g4kSN5UNvD8krtrlipuHPScF4SLUdShMbdJ2J9VaOup8vk0bSQ87GxunUpz8+
 SoD0jLdQM0Fh7yxAr/J7GP4JydtSOuNOhGtaMWbxTfpGIBJh+RADJhxSLA522S8XoRVc7sk7pBM
 NTEf34Qk0kZ98QqKUH7hki3E/Jf+m0rhYtbQo8R+/MpMqit86as/mhjRJEtzXoD8IQ/NBNpIwxG
 kTl6vKI2j0+1KCfo4/oSiSrHfJN7aq8ejI474pp1dQZnhTgWh6f5SNYK+3odRyHqrm4iPtRindN
 DqItEE7wwzVJ9Q5YjpJ2bMcpQje2blME8RVkO4aXQwhWa45DgWbw8Z+PQ5bo3ZXGANXhXBqYxhB
 8+UnN9hgM3HtiKTo1RV4zfVDHjCRjcxxoJdSijwoCvnhcA09qTjlfDZB8E1rC2w3cT3WmrkH+N7
 HAxR1w9KkFs2NFVEQRA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX24St0VsyBscZ
 AFa55h/SyJDW1rJWboZXsSKPTcSfNnJBBoPUH1hXWRSuSVcXATa5fa3/ZUq+MLEhUEosCzeO0cg
 kojGb1C0Kssd6/wtkFgCnVrv/7m7/R0=
X-Proofpoint-ORIG-GUID: qhPu_ujNPp0aDmtnGoUVdaeB276zDxHW
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1ac650 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=RgBw9RmQAAAA:8 a=OuZLqq7tAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=umpqHTVMvhUjaaF0bewA:9 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-GUID: qhPu_ujNPp0aDmtnGoUVdaeB276zDxHW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061

On 12/9/26 11:07 PM, Erikas Bitovtas wrote:
> From: Vitalii Skorkin <nikroksm@mail.ru>
> 
> SM7125 uses the same protection domains as SC7180. Add it to the list of
> supported platforms.
> 
> Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
