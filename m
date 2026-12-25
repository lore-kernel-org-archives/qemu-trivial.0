Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02FB7606A31A
	for <qemu-trivial@archiver.kernel.org>; Fri, 25 Dec 2026 21:59:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aqfabVGy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-trivial-bounces@nongnu.org>)
	id 1xhDJx-0002nD-GL; Fri, 25 Dec 2026 16:59:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <shraavastib@gmail.com>)
 id 1xhCFx-0003Qn-1E
 for qemu-trivial@nongnu.org; Fri, 25 Dec 2026 15:51:17 -0500
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <shraavastib@gmail.com>)
 id 1xhCFv-0005jw-89
 for qemu-trivial@nongnu.org; Fri, 25 Dec 2026 15:51:16 -0500
Received: by mail-dy1-x1330.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso5773416eec.0
 for <qemu-trivial@nongnu.org>; Fri, 25 Dec 2026 12:51:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798231873; x=1798836673; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=PE1CUiy0r2/HjDMr4o7mDj5xLbJZfjDDLrh+4WFCJKU=;
 b=aqfabVGyNQExIHbmTFG7DMFhMNC4YJDxqyCkBY8vJ7yCtIMxhZCJefQ/29OiHGWCN/
 1VKvxhKZiNNhvjpLGE8DgAApte/3vBXxVHX5icjnCkxhll4ocaL4QwGviQGPCOfbyFgO
 M62EFqGBrJJAfYIDRXELMRvvNu4xZ6GNxqfhhHjouB5+JjHxvXDO0yFhzEaJWiWEq5GR
 6y9cGx581iyd+By583uxWODDSnnmb3JajJ6IDy6+Jq6UBYNLdkENg2mAtMhjqmouLYka
 oocsQQWFjwu+hA2sI3i0/qTYMJChdcZwCro0hvb2WPJVfr2jth6UBZjq2Fwnlww3RPpt
 2f1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798231873; x=1798836673;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PE1CUiy0r2/HjDMr4o7mDj5xLbJZfjDDLrh+4WFCJKU=;
 b=mfQTi5U55MhtSBub2AgJSfnA09N6Iwz2Lbae/Rb5tSotnp1rCpJea55HWQAyjn78Nu
 XlwKu8XnD4IkWSQmvCZpPdkuVIzmobMTCjVM6j3te6yegbUJKgGkshv6vqp/BOl9974/
 IYUqXBv42PupFzIUAv0rQMeo1guz8BG7Im+HwKOrvItn1qvviw+0OMyCSFaR65in5mNP
 CkFN9JDLflcmlqC7IoFpUUFvV4Arqd4C1PJD/z3mZkD0rtPwKDEkmjrdRynPDG7vsCcd
 OLYofOPRnrKBKulbOoYlZqWB+b3DUiNpqTYJlxFxyiP6brtXoHuibWWxz54HAvYN7ccw
 C4Lw==
X-Forwarded-Encrypted: i=1;
 AL+hErGqw30Ldr27N31x6qSJSyei5yMhsyoj5Suv7wfgwS6l+ACzarLdD9HK6dPhYENZSJ4449wQM9lLlgZVpPo=@nongnu.org
X-Gm-Message-State: AB4q+uHBSBm5nmrAescfpyCAMafgC2CNz68m+mW6ATe5IDVq/6kMx8qB
 0I9EIUZskmLV58aVcmFB9nhL8k4uFMALWZ+y9/qjkX7f/YhFJmyhCPuv
X-Gm-Gg: AZFdTZdvw0DsI24SnXP3NsZwOu5/5NA4Pr9kt7Rx/IL6NEMi97sT9HQHscvzE5oqEUl
 2z82VmPA7u02Wdp6wYxj4Znqp5yNGx+2U6nNOLIt5lJ+qz7ZkmJjcfpdVKVoLUdoTD4mfw/dRCh
 nHq2OlVQf2Ice6y2Ve5OWJ1AjCg/n7OS1U4iCDvHJigAVzqixqJcdA71HAfarauCCQJCwaM0IwH
 9sta5tA/Grk567BLNT7W+o7gey4yr5IlUB/ugNYWrSoFD0pv9N5tvWB0erNUZrF7u51ii1Z9CIN
 DaPodnHlhaLljGqcue+kZfS1RNs6njwGTfLcRgONoLuaMbufO5sQSqFNpvP1KZcW7feHa4mfCJH
 gjBlVJzSQdPL4pp2DjP/xE4ndWkg0gnGN0ZAtdA0leMz3WnFdVFeNx619Phm1vKIMDZ/xXDYCA+
 lHzto4C7LaKzXCwv1gaigiRbUQjr4MfbB6Y3XZIlpaLhtoBNu+zmhx+MlV6TQAfpMUwfeWzS4I5
 FM2d4yAKcUIp0bJZsmNOSmYCK8c4Seo2EgfZhOde19KzlxRpLotGwAoU8zENyyhRwkvcjG7p4q+
 ax94jAqASE5q2+iPXsNkVSwehCGO2XlsZ7LK3ODvSdVfIagLhNWTP1z5Ck1zzpSCEOCz8Idgx/f
 gzhZvse6MG5kqsJrjW2O1neg/Rxt1J90M4jL3GW9tngNDmw==
X-Received: by 2002:a05:7300:7309:b0:386:c4f1:bbdb with SMTP id
 5a478bee46e88-38b278cfd7emr18400796eec.21.1798231873007; 
 Fri, 25 Dec 2026 12:51:13 -0800 (PST)
Received: from localhost.localdomain ([2601:646:a000:fa4:41f8:d2dc:b6d9:db29])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1f6b7ad0sm22196016eec.12.2026.12.25.12.51.12
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 25 Dec 2026 12:51:12 -0800 (PST)
From: Shraavasti Bhat <shraavastib@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S . Tsirkin" <mst@redhat.com>, qemu-trivial@nongnu.org,
 John Snow <jsnow@redhat.com>, Shraavasti Bhat <shraavastib@gmail.com>
Subject: [PATCH] hw/pci/pcie_host: Make pcie_host_mmcfg_map/unmap() static
Date: Fri, 25 Dec 2026 12:49:45 -0800
Message-ID: <20261225204945.54407-1-shraavastib@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1330;
 envelope-from=shraavastib@gmail.com; helo=mail-dy1-x1330.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 25 Dec 2026 16:59:28 -0500
X-BeenThere: qemu-trivial@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: <qemu-trivial.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-trivial>
List-Post: <mailto:qemu-trivial@nongnu.org>
List-Help: <mailto:qemu-trivial-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-trivial>,
 <mailto:qemu-trivial-request@nongnu.org?subject=subscribe>
Sender: qemu-trivial-bounces+qemu-trivial=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Functions pcie_host_mmcfg_map() and pcie_host_mmcfg_unmap() are made static.
Their only caller is pcie_host_mmcfg_update(), in the same file.
The prototypes are removed from include/hw/pci/pcie_host.h.
pcie_host_mmcfg_init() is kept public, given it is used by gpex,
xilinx-pcie, aspeed_pcie.
pcie_host_mmcfg_update() is kept public as it is used by q35, ppc440.
No functional change.

Signed-off-by: Shraavasti Bhat <shraavastib@gmail.com>
---
First patch, no functional change.
Intent email: https://lore.kernel.org/qemu-devel/CAGq_MYmGFn1pRfsMC4p1h4_ek1NnOrBCvPxbE4bex-6YOYwftg@mail.gmail.com/

Testing: all targets build, clean.
make check-qtest-x86_64 passes, including q35-test and bios-tables-test.
3 failures (macOS, exFAT) virtio-9p hardlink_file, test-filter-buffer,
test-filter-redirector also fail on unpatched master.

 hw/pci/pcie_host.c         | 5 ++---
 include/hw/pci/pcie_host.h | 2 --
 2 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/hw/pci/pcie_host.c b/hw/pci/pcie_host.c
index 3717e1a086..65343a077a 100644
--- a/hw/pci/pcie_host.c
+++ b/hw/pci/pcie_host.c
@@ -82,7 +82,7 @@ static void pcie_host_init(Object *obj)
                           PCIE_MMCFG_SIZE_MAX);
 }
 
-void pcie_host_mmcfg_unmap(PCIExpressHost *e)
+static void pcie_host_mmcfg_unmap(PCIExpressHost *e)
 {
     if (e->base_addr != PCIE_BASE_ADDR_UNMAPPED) {
         memory_region_del_subregion(get_system_memory(), &e->mmio);
@@ -99,8 +99,7 @@ void pcie_host_mmcfg_init(PCIExpressHost *e, uint32_t size)
     memory_region_set_size(&e->mmio, e->size);
 }
 
-void pcie_host_mmcfg_map(PCIExpressHost *e, hwaddr addr,
-                         uint32_t size)
+static void pcie_host_mmcfg_map(PCIExpressHost *e, hwaddr addr, uint32_t size)
 {
     pcie_host_mmcfg_init(e, size);
     e->base_addr = addr;
diff --git a/include/hw/pci/pcie_host.h b/include/hw/pci/pcie_host.h
index f09de76bfe..28b4cf706b 100644
--- a/include/hw/pci/pcie_host.h
+++ b/include/hw/pci/pcie_host.h
@@ -49,9 +49,7 @@ struct PCIExpressHost {
     MemoryRegion mmio;
 };
 
-void pcie_host_mmcfg_unmap(PCIExpressHost *e);
 void pcie_host_mmcfg_init(PCIExpressHost *e, uint32_t size);
-void pcie_host_mmcfg_map(PCIExpressHost *e, hwaddr addr, uint32_t size);
 void pcie_host_mmcfg_update(PCIExpressHost *e,
                             int enable,
                             hwaddr addr,
-- 
2.54.0 (Apple Git-157)


