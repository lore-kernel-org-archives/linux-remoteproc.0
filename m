Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325706;
	b=SSHYO7cXRcE9SWwgLBGgz0FC2gQlHYzwaaUYVHdyeRJGDh1zcAD4TcVspQvg0oQF0TnH
	 rT/kQAQlX8XuiNQMQKu+yiFtiQbBRsh9NxEPkJYaRcXbYHanVg3NryrAlYxD//4ML2DdH
	 jr86M2ZwKX8rOmVbsOf6dl/LMfWCaTWK5nwjMevhYShka/O7z33VubVnfUnvmj9kWTzRy
	 ECJzk7WT90XDMuk/3bAEVJW8/OEX9mA7UacfjMcLkgWrCWreyFSTnBDaxVKVBDFrCEc6o
	 vejTngSd4lZ5Zy23LT+dza3mlkZYvzHkEEHwzhA0UhYl5SCWGkzgSidSMdEvgCBPACg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325706;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pU1nwjsS5Uj180/wKNxK0MFwmm5nng78xef0PTBgJOg=;
	b=ngkU0ki3asX115XARzuqDvzEjUg9Z2rp0fElGsmzadXzutdVbpen2N3AbdjOnukPOlVq
	 GlSsd+NXr9GOYOlghvG03djSA4YsCBYUn4L2LXs1f529BXB8FkGgSJvkyr+0FTtVbcP0d
	 zVBJqD6Do3JPT1S+s5vXubi4Z7l9Z7yPYgFtdTrzu5NbuNZbnwqI7QxBc23qz7WYpe97n
	 YQkBFdjSIWUMU8jMAZB4La0JegQjEAy3FQA5IushvfhFv7izwFreP2C7VY78DX0FlLluA
	 YoUq0IXB9NOi+aiDWnuk1BXgNpzS8PK2OCUQsHSKiSfhaummV3WAli+mwnjqn2iQiJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wj0Tmzmp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aXVRbmJ1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB713606A32C
	for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 09:08:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB713606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wj0Tmzmp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aXVRbmJ1
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7cuB33917717
	for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 09:08:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pU1nwjsS5Uj180/wKNxK0MFwmm5nng78xef0PTBgJOg=; b=Wj0Tmzmpm9UcvnRb
	4G5BasxtHKWwktoTORKNSRLNl91vIZ+ZuHkbQj4Gq7P+ure1UL9Ec/esBQDaUEPK
	9meKG+KGNeUrfi5q2ryGn42YT+5mCPrHjjfLMrmFUW0J6pNWlQRo7Ysqzs04lmNn
	fa//wzqG27yjPgCWPHz3XvTtueilq5q18kjqfkg0x2q2Ruty04R1q+0oJNTj8e2D
	HUfXgpoIJ6TU5GDDmuOUft/0pVa9iJCeBOEASrewYj8/TTPHAn7L2QBy+IYs0I6Y
	6L1pfnYKltsP1LpvFY/R9ikSIURLgyyaAuxQ5c4kegfS4ZUeF2ym2qdie0W5QPcN
	fA1Adw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgrc22-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 09:08:24 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-550b1b21674so663211cf.1
        for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 01:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797325704; x=1797930504; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pU1nwjsS5Uj180/wKNxK0MFwmm5nng78xef0PTBgJOg=;
        b=aXVRbmJ1ZBqGeLtbZrj42QqMlC9te9t348Ay1IAPEkm0RhP2xquvld/OUAWSXHIw+K
         /8ZhkKnVkpaHYonLBrpH/coTxHNxpVAlDHxYK2nBxcaR/83xpXVoQBLeNVmNaJHrr57K
         AJMNCoaJVdYsFVP+T1F8YyUF8NKp/IFLlRrVLNMQXgqcTg+i7SrLUsyiqE6tXbqnnnvg
         H+zJYV1NMxH+W6YryNyWKpRQ7DDuL30Na8eEUtHyJH8RzkhJbar3X3P9k7fVWNxk2PWF
         sEcw06pgTykYTsnl+I+QEMY73+p7ey6atskMIqSzGQwmxcrX+sCxznAL9c9lq2dNegUt
         Clsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325704; x=1797930504;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pU1nwjsS5Uj180/wKNxK0MFwmm5nng78xef0PTBgJOg=;
        b=aH8fj9rEYy+2oASgE4nfyIuoQ/MjMRRH3hjFXMByNr2v2hXNF+aXcRXqMzRvmMSiIT
         TfuuLNwgziC9e47DrTAnD50W82RMbuXgucmHQhWt524U3xPbsznTttp17wIzzHCoTqQW
         rKC6XJHlAahdW7uv5rMh8y5I5c9EfKYZ4TAfn2TERbfssV7lm9ztewO/6EErnKcMAolR
         Av/wlOs/Fzws4MkNNZprTISF/X71dL72V0lQ3DcxdTLHZU7N2Y//e+2UTQ/PH+c8rmAm
         xmEFI2n67y5bHo14w2YkMElKXfpwp9dkMYk9kYXd2hTSOcY7pOC6p6+rq6dWlu507Mg5
         MG7A==
X-Forwarded-Encrypted: i=1; AL+hErHX0mnXvPY8XsqIC3r9FLE7DYhCuDqkCYp/eZez73570e9FWYAfg3jr0PFhRn6qc/cUEa3X1zmNiC8jvt3TCrcC@vger.kernel.org
X-Gm-Message-State: APuU4Z/uy6qwKfTSWi9xDAAOYzkyouNBqtaq/Yhm7tMVqarvdc+4NW0m
	kwr66q6Z03E9O+zPdoe7FqbRfnZzmy2y7mOVwE0j1lacjdWXEFOpiuFchcP9r8LXwlV9yzS225n
	nY3YUXlzmK8EWqKEkHRKcB1O6Vf81HaZOUkJa8eBtkoEiE8/1V16Qz6E/K7+e+t57RaLqPo07
X-Gm-Gg: AZFdTZc9lvqnLHCu3EPTUIA8ztke+MPJtnAdKeYyIKWjSf2sA3Ch1rvXBMZpQDVH5lM
	yrzhrWdryurELDgw36qipHmifG1Havvk/FOcmjsBp43ZUTOz6O50mH583F5z3fIAKcm0pUI16EP
	RZMJ+78AIVPlF9uwPH0Q6eIhMIi+uj7f/BU0L1PgSpJapfI/TtGI8o/JMbD90foquYTfMkb0nnS
	d4WA9gwjj5ItP5PJjVXi8MxCRqpSyHperidOpn8Bq4Zf1De65BpIkXIQSMUqUZXPEn60zkiTOW3
	X+EwOb+wgRlFSQ2fvxzpCtDRmtiNLyf/Ma5YDuzXTyfiUoFV71Sz1eAN/su4v46v54QUcEsKJO9
	4hM0EVfiGLfk2iJ8SAY2IrSGqIKpUMtJ9xA5fMM8Sm7BOOfNYllyJtjcAYtJy5zwqHr0EHTQ=
X-Received: by 2002:ac8:6649:0:b0:54d:abe1:b2bb with SMTP id d75a77b69052e-560301ff45bmr28139801cf.4.1797325704093;
        Tue, 15 Dec 2026 01:08:24 -0800 (PST)
X-Received: by 2002:ac8:6649:0:b0:54d:abe1:b2bb with SMTP id d75a77b69052e-560301ff45bmr28139281cf.4.1797325703499;
        Tue, 15 Dec 2026 01:08:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657363e90sm36237966b.5.2026.12.15.01.08.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:08:22 -0800 (PST)
Message-ID: <ce22b88e-f970-4022-8e69-57aab0c7ed83@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:08:21 +0100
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
Subject: Re: [PATCH v4] remoteproc: qcom: Fix coredump segment addresses for
 relocatable firmware
To: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
References: <20261210-adsp_ss_dumps_parse-v4-1-297e8cce78cb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-adsp_ss_dumps_parse-v4-1-297e8cce78cb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: -RhzzyRRPE9aERhla4WDTIV9xqRmRQyQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX4sCaT2lTw4V5
 BcAQMQWXpaxv20KW+dasBN9KtkJsmatNQC9H06z+6Q/nq87l9AC4/PoX35flGqtWe1LLdam+OfP
 UixgBKKz9KAErmubTVDU7BR56aImRN8=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b210388 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=pmQWqjJ-Ey6UHU1DFZoA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfXwv4MGCREHqgt
 YSVT37Nix2zr9KlZuKB5PK8MG2kNxq4qu2ZczIbOzVD2E+/TU3fPWp8pRTZHDymXe2vgBgeZG5+
 I5bQbi4OR9ChW7k8KEbzZ6AIoGEVjp1fqOM0qXe6SNutSadrshPpis91XGYV12YXocfGGXfj5gQ
 /jxxa56I39hB8PpAEJkzh4iz+C8dh4RYC+yBfpC1/JUia234rVSEIvtZPqCT0wX4V4WqmZF3BsO
 fCXJUoSrIIzlHiVJ34BaLCfeeeZy71RFXq7Nh1hNzV/RKcgeGDNEICBJxdgrqk3vnaX6RMIS80H
 RgE6o4NziH0CgoQl0VGh1yB/4/xLZIuRgU3Fn6BT2CKvl6EWCvxF4bM3j/wOu6spJBd/lxlAwEE
 YfELi6C3u3+JUFd2JUDqwxdRGAnpbkfaVuuopGzXShc+QD67+KIi6K5b2Vbj7V9vyMaBm7RIztp
 8og0gZBc7IXhQJwHOJw==
X-Proofpoint-ORIG-GUID: -RhzzyRRPE9aERhla4WDTIV9xqRmRQyQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150036

On 12/10/26 1:45 PM, Anurag Pateriya wrote:
> For relocatable Qualcomm firmware images, the loader places the image at
> a runtime physical address that may differ from the ELF-linked base.
> Coredump segments are registered using ELF-linked addresses, which the
> coredump framework writes verbatim into the output ELF's p_paddr and
> p_vaddr fields.

[...]


> -	offset = da - adsp->mem_reloc;
> +	offset = da - adsp->mem_phys;

Sashiko suggests we can now get rid of (dtb_)mem_reloc altogether

Konrad
